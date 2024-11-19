From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Tue, 19 Nov 2024 18:01:19 +0000
Message-ID: <352617.rc1848820856@nixpkgs.nixlore.dev>
In-Reply-To: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev> <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#discussion_r1848820856
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -1,75 +1,63 @@
> [...]
> +, alsa-lib
> +, pkg-config
>  }:
> -
> -stdenv.mkDerivation {
> +let
> +  python = python3.withPackages (ps: with ps; [ pillow ]);
> +  platform = if stdenv.isLinux then "X64" else "OSX";

```suggestion
  platform = if stdenv.hostPlatform.isLinux then "X64" else "OSX";
```
