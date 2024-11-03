From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlock: init at 1.0.0
Date: Sun, 03 Nov 2024 13:35:23 +0000
Message-ID: <344896.rc1826984284@nixpkgs.nixlore.dev>
In-Reply-To: <344896.rc1779905917@nixpkgs.nixlore.dev>
References: <344896@nixpkgs.nixlore.dev> <344896.rc1779905917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344896#discussion_r1826984284
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlock/package.nix b/pkgs/by-name/tl/tlock/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildGoModule rec {
> +  pname = "tlock";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "eklairs";
> +    repo = "tlock";
> +    rev = "v${version}";

refs/tags is the recommended approach. Otherwise the fetch fails if there is a branch with the same name.
