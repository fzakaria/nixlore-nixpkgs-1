From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Sat, 05 Jul 2025 09:04:27 +0000
Message-ID: <420566.rc2186993437@nixpkgs.nixlore.dev>
In-Reply-To: <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2186993437
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  mbedtls = fetchFromGitHub {
> +    owner = "ARMmbed";
> +    repo = "mbedtls";
> +    rev = "v3.5.1";
> +    sha256 = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
> +  };

Those two revs are probably tags, right?

```suggestion
  nng = fetchFromGitHub {
    owner = "nanomsg";
    repo = "nng";
    tag = "v1.6.0";
    sha256 = "sha256-Kq8QxPU6SiTk0Ev2IJoktSPjVOlAS4/e1PQvw2+e8UA=";
  };

  mbedtls = fetchFromGitHub {
    owner = "ARMmbed";
    repo = "mbedtls";
    tag = "v3.5.1";
    sha256 = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
  };
```
