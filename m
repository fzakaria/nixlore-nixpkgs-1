From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.13.2 -> 0.14.1
Date: Mon, 26 Aug 2024 04:13:20 +0000
Message-ID: <337388.rc1730637347@nixpkgs.nixlore.dev>
In-Reply-To: <337388.patch.9e01f2b6acad@nixpkgs.nixlore.dev>
References: <337388@nixpkgs.nixlore.dev> <337388.patch.9e01f2b6acad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337388#discussion_r1730637347
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/frigate.nix b/nixos/tests/frigate.nix
> @@ -40,7 +40,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
>          ];
>          serviceConfig = {
>            DynamicUser = true;
> -          ExecStart = "${lib.getBin pkgs.ffmpeg-headless}/bin/ffmpeg -re -f lavfi -i smptebars=size=800x600:rate=10 -f mpegts -listen 1 http://0.0.0.0:8080";
> +          ExecStart = "${lib.getBin pkgs.ffmpeg-headless}/bin/ffmpeg -re -f lavfi -i smptebars=size=1280x720:rate=5 -f mpegts -listen 1 http://0.0.0.0:8080";

```suggestion
          ExecStart = "${lib.getExe pkgs.ffmpeg-headless} -re -f lavfi -i smptebars=size=1280x720:rate=5 -f mpegts -listen 1 http://0.0.0.0:8080";
```
