From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Tue, 18 Mar 2025 11:58:41 +0000
Message-ID: <389678.rc2000889494@nixpkgs.nixlore.dev>
In-Reply-To: <389678.patch.faab78f8d716@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.patch.faab78f8d716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r2000889494
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +    # Use system bfort
> +    substituteInPlace config/packages/sowing.py \
> +      --replace-fail "bfort = os.path.join(archdir,'bin','bfort')" \
> +      "bfort = '${sowing}/bin/bfort'"
> +  '';
> +
> +  # The environment variable SLEPC_DIR should be set to the build directory.

Don't simply say in human language what is written in Bash, explain why you write things.

```suggestion
  # Usually this project is being built as part of a `petsc` build or as part of
  # other projects, e.g when `petsc` is `./configure`d with
  # `--download-slepc=1`. This instructs the slepc to be built as a standalone
  # project.
```
