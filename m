From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-bestsource: init at R6
Date: Sat, 03 Aug 2024 00:30:42 +0000
Message-ID: <331874.rc1702418311@nixpkgs.nixlore.dev>
In-Reply-To: <331874.patch.470c1addffba@nixpkgs.nixlore.dev>
References: <331874@nixpkgs.nixlore.dev> <331874.patch.470c1addffba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331874#discussion_r1702418311
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-bestsource/package.nix b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    fetchSubmodules = true;
> +    owner = "vapoursynth";
> +    repo = "bestsource";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-ICkdIomlkHUdK6kMeui45fvUn4OMxSrP8svB2IN+GCg=";
> +  };

Oh, the `R` shouldn't be feature in the derivation, only within the tag. Not sure if version should be set to `6` or `6.0.0` though

```suggestion
  version = "6";

  outputs = [
    "out"
    "dev"
  ];

  src = fetchFromGitHub {
    fetchSubmodules = true;
    owner = "vapoursynth";
    repo = "bestsource";
    rev = "refs/tags/R${finalAttrs.version}";
    hash = "sha256-ICkdIomlkHUdK6kMeui45fvUn4OMxSrP8svB2IN+GCg=";
  };
```
