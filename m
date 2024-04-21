From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Sun, 21 Apr 2024 21:16:49 +0000
Message-ID: <305132.rc1573920302@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.1c94d744aca3@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.1c94d744aca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1573920302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = "filesender-${version}";
> +    hash = "sha256-49Yq2JFXA5Izl+QnGvc8hXOHIw52L09CwikGa3+F20s=";
> +  };
> +
> +  patches = [
> +    ./separate_config_dir.patch # /nix/store is read-only, but filesender searches config inside of installation directory. this patch changes search directory to FILESENDER_CONFIG_DIR environment variable.
> +    ./separate_log_dir.patch # same as above, but for logs.

```suggestion
    # /nix/store is read-only, but filesender searches config inside of installation directory.
    # This patch changes search directory to FILESENDER_CONFIG_DIR environment variable.
    ./separate_config_dir.patch
    # same as above, but for logs
    ./separate_log_dir.patch
```
