From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code2prompt: 1.1.0 -> 2.0.0+git-2025-03-31
Date: Tue, 01 Apr 2025 12:57:14 +0000
Message-ID: <395070.rc2022803589@nixpkgs.nixlore.dev>
In-Reply-To: <395070.patch.dbfa6b2faa0e@nixpkgs.nixlore.dev>
References: <395070@nixpkgs.nixlore.dev> <395070.patch.dbfa6b2faa0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395070#discussion_r2022803589
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
> @@ -4,31 +4,31 @@
> [...]
> -    # src is missing Cargo.lock
> -    ln -s ${./Cargo.lock} Cargo.lock
> -  '';
> -
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    perl

```suggestion
    rustPlatform.bindgenHook
```
I believe right place for `perl` is in buildInputs
nix-init also picked up
`libgit2` and `zlib` so you can add them to buildInputs
