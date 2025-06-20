From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rime-wanxiang: add data updater
Date: Fri, 20 Jun 2025 04:04:59 +0000
Message-ID: <418310.rc2157996909@nixpkgs.nixlore.dev>
In-Reply-To: <418310.patch.1e8f0fd84eef@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev> <418310.patch.1e8f0fd84eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310#discussion_r2157996909
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -20,14 +25,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      librime
> +    rime-data

`rime-data` is not executed during the build; actually, there is no need to add it to any of the dependency lists. I put is in `buildInputs` simply because of the [convention](https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies-overview), and thus the possibility that someone add some [setup hooks](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks) in one of the transitive dependencies.
