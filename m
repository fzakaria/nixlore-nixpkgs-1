From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Sat, 23 Nov 2024 10:03:00 +0000
Message-ID: <352617.rc1855163325@nixpkgs.nixlore.dev>
In-Reply-To: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev> <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#discussion_r1855163325
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -1,75 +1,75 @@
> [...]
> +  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework Foundation";
>  
> -  passthru.updateScript = unstableGitUpdater {
> -    url = "https://github.com/Mdashdotdashn/littlegptracker.git";
> -  };
> +  installPhase =
> +    let
> +      extension = if stdenv.isDarwin then "app" else "x64";

```suggestion
      extension = if stdenv.hostPlatform.isDarwin then "app" else "x64";
```
