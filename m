From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: Also listen on port 5000
Date: Sat, 04 Jan 2025 01:02:57 +0000
Message-ID: <370762.c2569976011@nixpkgs.nixlore.dev>
In-Reply-To: <370762@nixpkgs.nixlore.dev>
References: <370762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370762#issuecomment-2569976011
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> Disregard this comment; the patch works.

~Are you using frigate authentication? The patch does not seem to work for me.~

~How I applied the patch:~
```nix
{
  disabledModules = [
    "services/video/frigate.nix"
  ];

  imports = [
    ./frigate-370762.nix # Full code of the module from the PR
  ];
}
```
~Nginx is now listening on port 5000, but the exports do not work:~
```
 [in#0 @ 0x2f6c2a40] Error opening input: Server returned 403 Forbidden (access denied)
Jan 03 16:54:42 oxygen frigate[3302549]: Error opening input file http://127.0.0.1:5000/vod/doorbell/start/1735944862/end/1735945200/index.m3u8.
Jan 03 16:54:42 oxygen frigate[3302549]: Error opening input files: Server returned 403 Forbidden (access denied)
```
~curl reports same error:~
```
❯ lsof -Pi :5000
COMMAND     PID  USER FD   TYPE  DEVICE SIZE/OFF NODE NAME
nginx   3308129 nginx 7u  IPv4 4193838      0t0  TCP localhost:5000 (LISTEN)
nginx   3308177 nginx 7u  IPv4 4193838      0t0  TCP localhost:5000 (LISTEN)

❯ curl localhost:5000/api/version
<html>
<head><title>403 Forbidden</title></head>
<body>
<center><h1>403 Forbidden</h1></center>
<hr><center>nginx</center>
</body>
</html>
❯ curl http://127.0.0.1:5000/vod/doorbell/start/1735945200/end/1735945800/index.m3u8
<html>
<head><title>403 Forbidden</title></head>
<body>
<center><h1>403 Forbidden</h1></center>
<hr><center>nginx</center>
</body>
</html>
```
