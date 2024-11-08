From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chars: add updateScript
Date: Fri, 08 Nov 2024 12:30:57 +0000
Message-ID: <336954.rc1834330911@nixpkgs.nixlore.dev>
In-Reply-To: <336954.patch.18457266102f@nixpkgs.nixlore.dev>
References: <336954@nixpkgs.nixlore.dev> <336954.patch.18457266102f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336954#discussion_r1834330911
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chars/default.nix b/pkgs/tools/text/chars/default.nix
> @@ -19,6 +20,10 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ Security ];
>  
> +  passthru = {
> +    updateScript = gitUpdater { rev-prefix = "v"; };

The gitUpdater can not update `cargoHash`. Use the following instead:

```suggestion
    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
