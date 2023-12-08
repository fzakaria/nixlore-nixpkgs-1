From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: 2023.10.1 -> 2023.12.0
Date: Fri, 08 Dec 2023 21:37:52 +0000
Message-ID: <272541.rc1421046240@nixpkgs.nixlore.dev>
In-Reply-To: <272541.patch.47a92aac1e41@nixpkgs.nixlore.dev>
References: <272541@nixpkgs.nixlore.dev> <272541.patch.47a92aac1e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272541#discussion_r1421046240
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -82,12 +82,14 @@ in buildNpmPackage rec {
>      libsecret
>    ];
>  
> -  preBuild = ''
> +  # FIXME add back once upstream moves to Electron >= 26
> +  # we use electron_26 because electron_25 is EOL
> +  /*preBuild = ''

Maybe worth asserting on version to force to re-evaluate on upgrade e.g.

```nix
preBuild = let skipCheck = lib.versionOlder version "2023.12.1"; in assert skipCheck; lib.optionalString (!skipCheck) ''
…
```

Don’t really care too much about the specific construction, just that it goes boom so we don’t forget about it.
