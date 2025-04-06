From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sstp: fix server certificate verification
Date: Sun, 06 Apr 2025 03:37:47 +0000
Message-ID: <395241.rc2030026685@nixpkgs.nixlore.dev>
In-Reply-To: <395241.patch.c886ff845605@nixpkgs.nixlore.dev>
References: <395241@nixpkgs.nixlore.dev> <395241.patch.c886ff845605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395241#discussion_r2030026685
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sstp/package.nix b/pkgs/by-name/ss/sstp/package.nix
> @@ -34,14 +36,20 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [
>      pkg-config
>      autoreconfHook
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
Always use `makeBinaryWrapper` unless you have a good reason not to. It's more robust than the bash script created by `makeWrapper`, as it generates and compiles C code.
