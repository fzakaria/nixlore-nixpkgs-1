From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Frigate: cannot create exports
Date: Thu, 02 Jan 2025 19:58:11 +0000
Message-ID: <370349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370349
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Clicking "export" on a camera reports "success" in UI but in reality fails with following in the logs:
```
[2025-01-02 10:26:32] frigate.record.export          ERROR   : Failed to export recording for command ffmpeg -hide_banner -y -protocol_whitelist pipe,file,http,tcp -i http://127.0.0.1:5000/vod/doorbell/start/1735838782/end/1735842382/index.m3u8 -c copy -movflags +faststart /var/lib/frigate/exports/doorbell_0dnewp.mp4
[2025-01-02 10:26:32] frigate.record.export          ERROR   : [tcp @ 0x2a86cf40] Connection to tcp://127.0.0.1:5000 failed: Connection refused
[in#0 @ 0x2a869a40] Error opening input: Connection refused
Error opening input file http://127.0.0.1:5000/vod/doorbell/start/1735838782/end/1735842382/index.m3u8.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Go to the main frigate page
2. Click on any camera
3. Click "Export" with any parameters
4. UI will report success but an export is not generated

## Expected behavior

Export is generated

## Additional context

Looks like frigate hardcodes the path to export API [here](https://github.com/blakeblackshear/frigate/blob/v0.14.1/frigate/record/export.py#L188) and [here](https://github.com/blakeblackshear/frigate/blob/v0.14.1/frigate/record/export.py#L216). I have no experience running frigate on a non-NixOS environment, but this code seems to make an assumption "API is available at localhost over port 5000".

On NixOS that does not seem to be the case:
```
❯ netstat -ntlp
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State       PID/Program name    
tcp        0      0 127.0.0.1:5001          0.0.0.0:*               LISTEN      2765676/python3.12  
tcp        0      0 127.0.0.1:5002          0.0.0.0:*               LISTEN      2765676/python3.12  
tcp        0      0 127.0.0.1:8082          0.0.0.0:*               LISTEN      2765822/frigate.out 
tcp        0      0 172.16.0.8:53           0.0.0.0:*               LISTEN      1069/unbound        
tcp        0      0 0.0.0.0:80              0.0.0.0:*               LISTEN      2767219/nginx: mast 
tcp        0      0 0.0.0.0:443             0.0.0.0:*               LISTEN      2767219/nginx: mast 
tcp        0      0 0.0.0.0:1935            0.0.0.0:*               LISTEN      2767219/nginx: mast 
tcp6       0      0 :::8555                 :::*                    LISTEN      64821/go2rtc        
tcp6       0      0 :::8554                 :::*                    LISTEN      64821/go2rtc        
tcp6       0      0 :::1984                 :::*                    LISTEN      64821/go2rtc        
```
This patch fixes the export functionality but it hardcodes the hostname (replace `my_frigate_fqdn` with the value of `services.frigate.hostname`.
```patch
diff --git a/frigate/record/export.py b/frigate/record/export.py
index d3eefc9b..f43da0d0 100644
--- a/frigate/record/export.py
+++ b/frigate/record/export.py
@@ -185,9 +185,9 @@ class RecordingExporter(threading.Thread):
         ).execute()
 
         if (self.end_time - self.start_time) <= MAX_PLAYLIST_SECONDS:
-            playlist_lines = f"http://127.0.0.1:5000/vod/{self.camera}/start/{self.start_time}/end/{self.end_time}/index.m3u8"
+            playlist_lines = f"https://<my_frigate_fqdn>/vod/{self.camera}/start/{self.start_time}/end/{self.end_time}/index.m3u8"
             ffmpeg_input = (
-                f"-y -protocol_whitelist pipe,file,http,tcp -i {playlist_lines}"
+                f"-y -protocol_whitelist pipe,file,http,tcp,tls,https -i {playlist_lines}"
             )
         else:
             playlist_lines = []
@@ -214,10 +214,10 @@ class RecordingExporter(threading.Thread):
             for page in range(1, num_pages + 1):
                 playlist = export_recordings.paginate(page, page_size)
                 playlist_lines.append(
-                    f"file 'http://127.0.0.1:5000/vod/{self.camera}/start/{float(playlist[0].start_time)}/end/{float(playlist[-1].end_time)}/index.m3u8'"
+                    f"file 'https://<my_frigate_fqdn>/vod/{self.camera}/start/{float(playlist[0].start_time)}/end/{float(playlist[-1].end_time)}/index.m3u8'"
                 )
 
-            ffmpeg_input = "-y -protocol_whitelist pipe,file,http,tcp -f concat -safe 0 -i /dev/stdin"
+            ffmpeg_input = "-y -protocol_whitelist pipe,file,http,tcp,tls,https -f concat -safe 0 -i /dev/stdin"
 
         if self.playback_factor == PlaybackFactorEnum.realtime:
             ffmpeg_cmd = (

```
I am not using frigate built-in authentication. This patch will probably not work unless nginx configuration is tweaked to allow same machine to access the api endpoint.

I am not 100% sure this bug is entirely on the module implementation in NixOS, but figured I would start by reporting an issue here.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.20241230.3ffbbdb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/nj8ah8wp5sxbah6qmqarv8cg7yrg7f0b-source`

```
## Notify maintainers

@mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370349
