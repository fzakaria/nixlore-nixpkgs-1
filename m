From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hexpatch: init at 1.9.3
Date: Sun, 10 Nov 2024 11:30:47 +0000
Message-ID: <346040.rc1835668080@nixpkgs.nixlore.dev>
In-Reply-To: <346040.r2425735613@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev> <346040.r2425735613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040#discussion_r1835668080
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Etto48";
> +    repo = "HexPatch";
> +    rev = "v${version}";
> +    hash = "sha256-yyYxRJ+o+Z5z7PmjcFCsahRXZ9JHFmGmituzGTxY6ec=";
> +  };
> +
> +  cargoHash = "sha256-bckZtHzgKQow7l2Cg6Xi1oNk13FH2xKe8cbZ/Xj9E04=";

These hashes need to be updated. I assume this built fine for you. That usually happens because Nix doesn't actually verify the hashes again if they are already cached locally. You can force a refetch by setting these hashes to an empty string.

Nix should then report the new (correct) hashes.
