From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Thu, 13 Mar 2025 18:06:37 +0000
Message-ID: <379091.rc1994073909@nixpkgs.nixlore.dev>
In-Reply-To: <379091.patch.2a51dde76b13@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev> <379091.patch.2a51dde76b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#discussion_r1994073909
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
> @@ -1,143 +1,179 @@
> [...]
> +      meta = with lib; {
> +        description = "Open source, distributed, transactional key-value store";
> +        homepage = "https://www.foundationdb.org";
> +        license = licenses.asl20;
> +        platforms = [ "x86_64-linux" ] ++ lib.optionals (!(avxEnabled version)) [ "aarch64-linux" ];
> +        # Fails when cross-compiling with "/bin/sh: gcc-ar: not found"
> +        broken = stdenv.buildPlatform != stdenv.hostPlatform;
> +        maintainers = with maintainers; [

```suggestion
        maintainers = with lib.maintainers; [
```
