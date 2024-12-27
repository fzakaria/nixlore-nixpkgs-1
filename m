From: "nodupe" <nodupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Filebot 5.1.5 package fails to load mediainfo library
Date: Fri, 27 Dec 2024 20:34:19 +0000
Message-ID: <368637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368637
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When running filebot from the command line the application tries to get information from the video file and fails

Failed to read media characteristics: MediaFile.mkv [Last-Modified: Fri Dec 27 19:58:12 CET 2024]: java.lang.UnsatisfiedLinkError: Unable to load library 'mediainfo':
/nix/store/g365mj7mxp4w5ig63fhwk0c9x0ji27vb-curl-8.11.0/lib/libcurl-gnutls.so.4: version `CURL_GNUTLS_3' not found (required by /nix/store/lys5nzni6zh1nkh6kj8pp3shcswwxddg-filebot-5.1.5/opt/lib/Linux-x86_64/libmediainfo.so)
/nix/store/g365mj7mxp4w5ig63fhwk0c9x0ji27vb-curl-8.11.0/lib/libcurl-gnutls.so.4: version `CURL_GNUTLS_3' not found (required by /nix/store/lys5nzni6zh1nkh6kj8pp3shcswwxddg-filebot-5.1.5/opt/lib/Linux-x86_64/libmediainfo.so)
Native library (linux-x86-64/libmediainfo.so) not found in resource path (/nix/store/lys5nzni6zh1nkh6kj8pp3shcswwxddg-filebot-5.1.5/opt/jar/filebot.jar)

## Steps To Reproduce

Steps to reproduce the behavior:

1. install filebot "nix-shell -p filebot" from 24.11 stable
2. /input_directory should countain media files (movies/TV/anime)
3.  run "filebot -script fn:amc --output /output_directory/ --action move /input_directory --conflict auto --def subtitles=en --def clean=y --def minFileSize=150000000 -non-strict --format " {plex.id} - by {director} [{vf},{vc},{ac}]"'

## Expected behavior

filebot should get all media files in /input_directory, detect information about the files and move them to /ouput_diretory folder

## Additional context

I've pinpoint an old version of filebot where this issue is not present and I am using it as a workaround

nix-shell -p filebot -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/5171d7b0a9fbaaf216c873622eb5115b6db97957.tar.gz

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11.20241225.4005c3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/smgkshm3r00a4rl7gw5ymgfqsd2k573l-source`
 -
## Notify maintainers

<!--
@gleber
@felschr
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368637
