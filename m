From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockfile-progs: fix cross
Date: Wed, 14 Feb 2024 10:02:18 +0000
Message-ID: <288534.rc1489211897@nixpkgs.nixlore.dev>
In-Reply-To: <288534.patch.96ce36b286be@nixpkgs.nixlore.dev>
References: <288534@nixpkgs.nixlore.dev> <288534.patch.96ce36b286be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288534#discussion_r1489211897
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lockfile-progs/default.nix b/pkgs/tools/misc/lockfile-progs/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>      mkdir -p $out/bin $out/man/man1
> -    install -s bin/* $out/bin
> +    install bin/* $out/bin
>      install man/*.1 $out/man/man1

```suggestion
    install -Dm755 bin/* -t $out/bin
    installManPage man/*.1
```
