From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.videoclip: init at 0-unstable-2024-03-08
Date: Thu, 23 Nov 2023 04:15:50 +0000
Message-ID: <269272.rc1402901112@nixpkgs.nixlore.dev>
In-Reply-To: <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
References: <269272@nixpkgs.nixlore.dev> <269272.patch.a8e2eae54c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269272#discussion_r1402901112
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
> @@ -0,0 +1,51 @@
> [...]
> +  patchPhase =
> +    ''
> +      substituteInPlace platform.lua \
> +      --replace \'curl\' \'${lib.getExe curl}\' \
> +    ''
> +    + lib.optionalString stdenv.isLinux ''
> +      --replace xclip ${lib.getExe xclip} \
> +      --replace wl-copy ${lib.getBin wl-clipboard}/bin/wl-copy

```suggestion
      --replace wl-copy ${lib.getExe' wl-clipboard "wl-copy"}
```
