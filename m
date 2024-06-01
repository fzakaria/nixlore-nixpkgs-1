From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.1.2 -> 2.2.0; {nixf,nixt}: init
Date: Sat, 01 Jun 2024 19:18:16 +0000
Message-ID: <316394.rc1623268321@nixpkgs.nixlore.dev>
In-Reply-To: <316394.patch.361faf65e9a6@nixpkgs.nixlore.dev>
References: <316394@nixpkgs.nixlore.dev> <316394.patch.361faf65e9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316394#discussion_r1623268321
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -1,103 +1,154 @@
> [...]
> +      env.CXXFLAGS = "-include ${nix.dev}/include/nix/config.h";
> +
> +      passthru.tests.pkg-config = testers.hasPkgConfigModules {
> +        package = nixt;
> +        moduleNames = [ "nixt" ];
> +      };
> +
> +      meta.description = "A library that defines how to traverse upon nix::Expr expression nodes";

This "description" is somehow outdated. Better reword it as:

```diff
- A library that defines how to traverse upon nix::Expr expression nodes
+ A supporting library that wraps C++ nix
```

?
