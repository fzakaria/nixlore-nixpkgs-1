From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Sat, 29 Jun 2024 22:21:09 +0000
Message-ID: <309100.rc1660033823@nixpkgs.nixlore.dev>
In-Reply-To: <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1660033823
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    dontConfigure = true;
> +    dontFixup = true;
> +    dontBuild = true;
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-v88a/NB7geQf4r9fNqV1qkq9m/uATqcS1l0ljgy4Fdg=";
> +  };
> +  nativeBuildInputs = [
> +    nodejs_22

Oh I know why `patchShebangs` doesn't work, because the `node` executable is not part of the host platform's `$PATH`, only the build target's `$PATH`. Try to add it also to `buildInputs`.
