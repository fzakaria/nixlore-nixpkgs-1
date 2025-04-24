From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drip: unbreak, modernize
Date: Thu, 24 Apr 2025 11:57:19 +0000
Message-ID: <394431.rc2058211828@nixpkgs.nixlore.dev>
In-Reply-To: <394431.patch.97607ae705d5@nixpkgs.nixlore.dev>
References: <394431@nixpkgs.nixlore.dev> <394431.patch.97607ae705d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394431#discussion_r2058211828
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drip/package.nix b/pkgs/by-name/dr/drip/package.nix
> @@ -31,16 +35,29 @@ stdenv.mkDerivation rec {
> [...]
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          which
> +          gnumake
> +          jdk8
> +        ]
> +      }
>      $out/bin/drip version

```suggestion
```

I guess this isn't needed anymore after adding the `versionCheckHook`
