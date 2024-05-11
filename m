From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: 1.0.4 -> 1.2.2
Date: Sat, 11 May 2024 17:52:20 +0000
Message-ID: <310567.rc1597485324@nixpkgs.nixlore.dev>
In-Reply-To: <310567.rc1597469267@nixpkgs.nixlore.dev>
References: <310567@nixpkgs.nixlore.dev> <310567.rc1597469267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310567#discussion_r1597485324
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/undocker/default.nix b/pkgs/tools/misc/undocker/default.nix
> @@ -1,25 +1,37 @@
> [...]
> +in
> +buildGoModule {
> +  pname = "undocker";
> +  inherit version src;
> +
> +  nativeBuildInputs = [ git gnumake ];
> +
> +  buildPhase = "make VSN=v${version} undocker";

Hmm, in that case, I don't think it's very important. @motiejus what do you think about this:
- Provide `VSNHASH` with some value to signify that it is not set ("release"?)
- Remove `leaveDotGit` and `git` dependencies

A bit unfortunate that there's no way to just simply get the VCS hash but maybe that's something that can be reconciled more generally down the road.
