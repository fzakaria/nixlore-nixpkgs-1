From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Tue, 18 Mar 2025 15:02:38 +0000
Message-ID: <389848.rc2001274697@nixpkgs.nixlore.dev>
In-Reply-To: <389848.patch.86e400b0d2b9@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev> <389848.patch.86e400b0d2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#discussion_r2001274697
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  # Network and io_uring not available in sandbox
> +  checkFlags = [
> +    "--skip=website::crawl"

```suggestion
  checkFlags = [
    # Network and io_uring not available in sandbox
    "--skip=website::crawl"
```
nit
