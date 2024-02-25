From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.memo: init at 0-unstable-2023-10-31
Date: Sun, 25 Feb 2024 04:30:25 +0000
Message-ID: <288105.rc1501741535@nixpkgs.nixlore.dev>
In-Reply-To: <288105.rc1501729358@nixpkgs.nixlore.dev>
References: <288105@nixpkgs.nixlore.dev> <288105.rc1501729358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288105#discussion_r1501741535
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/memo.nix b/pkgs/applications/video/mpv/scripts/memo.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  passthru.scriptName = "memo.lua";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/mpv/scripts
> +    cp -r memo.lua $out/share/mpv/scripts

Even `passthru.scriptName` is not needed because if will be computed from `pname`.
