From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Fri, 18 Apr 2025 06:49:50 +0000
Message-ID: <398406.rc2050170196@nixpkgs.nixlore.dev>
In-Reply-To: <398406.rc2048403608@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.rc2048403608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2050170196
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  buildAndTestSubdir = "crates/codebook-lsp";
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-mrC3fj6BJIpQRHVbMet7J0Vu9qowXJvm6D47YNK5eMg=";
> +
> +  nativeBuildInputs = [
> +    perl

Still fails without it:

```
warning: openssl-sys@0.9.106: configuring OpenSSL build: Command 'perl' not found. Is perl installed?
warning: openssl-sys@0.9.106: openssl-src: failed to build OpenSSL from source
error: failed to run custom build command for `openssl-sys v0.9.106`
```
