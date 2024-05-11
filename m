From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: 1.0.4 -> 1.2.2
Date: Sat, 11 May 2024 15:52:56 +0000
Message-ID: <310567.rc1597469267@nixpkgs.nixlore.dev>
In-Reply-To: <310567.patch.93220978d1f7@nixpkgs.nixlore.dev>
References: <310567@nixpkgs.nixlore.dev> <310567.patch.93220978d1f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310567#discussion_r1597469267
X-GitHub-Login: Aleksanaa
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

So we don't need `leaveDotGit` and `git` in `nativeBuildInputs` anymore?
