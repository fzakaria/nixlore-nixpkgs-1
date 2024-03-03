From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sql-migrate: init at 1.6.1
Date: Sun, 03 Mar 2024 22:44:05 +0000
Message-ID: <292579.rc1510417441@nixpkgs.nixlore.dev>
In-Reply-To: <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
References: <292579@nixpkgs.nixlore.dev> <292579.patch.99e38499cbb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292579#discussion_r1510417441
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sql-migrate/package.nix b/pkgs/by-name/sq/sql-migrate/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rubenv";
> +    repo = "sql-migrate";
> +    rev = "v${version}";
> +    hash = "sha256-l9HW8L9khr+UfxlhH9z2mrzjemlqRbnnM7rPsf9SCtg=";
> +  };
> +
> +  sourceRoot = "${src.name}";

This shouldn’t be needed in this case, [as per the manual](https://nixos.org/manual/nixpkgs/stable/#ssec-unpack-phase):

> if neither of sourceRoot and setSourceRoot are set, unpackPhase of the generic builder checks that the unpacking produced a single directory and moves the current working directory into it.

```suggestion
```
