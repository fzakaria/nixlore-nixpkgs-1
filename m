From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proto: init at 0.32.2
Date: Thu, 04 Apr 2024 10:15:39 +0000
Message-ID: <301492.rc1551396853@nixpkgs.nixlore.dev>
In-Reply-To: <301492.patch.b42ac8092316@nixpkgs.nixlore.dev>
References: <301492@nixpkgs.nixlore.dev> <301492.patch.b42ac8092316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301492#discussion_r1551396853
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "proto";
> +  version = "0.32.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "moonrepo";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-dWDHAfLg55fqPx3ZhDkA4PqoYgcJAUX43BrX43woLII=";

I get a hash mismatch on this:

```console
❯ nix build .#proto
error: hash mismatch in fixed-output derivation '/nix/store/jq4y15swb9m4bdaz6gv3pa3b30j0wnia-source.drv':
         specified: sha256-dWDHAfLg55fqPx3ZhDkA4PqoYgcJAUX43BrX43woLII=
            got:    sha256-QxaVXggVfr3O26RwSuUx4qpabhWE9+ZFLKRin/ya2e4=
```

Maybe they did a horrible thing and moved the tag?
