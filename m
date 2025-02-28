From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.14.1-alpha
Date: Fri, 28 Feb 2025 21:02:44 +0000
Message-ID: <383162.rc1976006718@nixpkgs.nixlore.dev>
In-Reply-To: <383162.rc1975955581@nixpkgs.nixlore.dev>
References: <383162@nixpkgs.nixlore.dev> <383162.rc1975955581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383162#discussion_r1976006718
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  lightning-app = mkYarnPackage {
> +    pname = "lightning-app";
> +    src = "${src}/app";
> +    version = "0.0.1";
> +    packageJSON = ./package.json;

Unfortunately this `packageJSON` [is imported by `mkYarnPackage`](https://github.com/NixOS/nixpkgs/blob/a0ff946d90629d646e3a5531e4142db41f4f4123/pkgs/development/tools/yarn2nix-moretea/default.nix#L271), but importing from a derivation (`src` here) is [not allowed in Nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#import-from-derivation), and enforced on the packages that `hydra.nixos.org` tries to build.

> [Import From Derivation](https://nixos.org/manual/nix/unstable/language/import-from-derivation) (IFD) is disallowed in Nixpkgs for performance reasons: [Hydra](https://github.com/NixOS/hydra) evaluates the entire package set, and sequential builds during evaluation would increase evaluation times to become impractical.
> Import From Derivation can be worked around in some cases by committing generated intermediate files to version control and reading those instead.

`offlineCache` [has to be used for the same reason](https://nixos.org/manual/nixpkgs/stable/#javascript-yarn2nix-pitfalls).

Most results of `git grep packageJSON` respect this prohibition of IFD.

You can try yourself by changing to `packageJSON = "${src}/app/package.json";` and running:
```
$ nix -L build --no-allow-import-from-derivation -f . lightning-terminal
[…]
       error: cannot build '/nix/store/x9fnv3vwl0p24a0h996622y7zkc3p0dn-source.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
```
