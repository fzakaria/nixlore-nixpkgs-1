From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwertone: init at 0.5.0
Date: Wed, 23 Apr 2025 07:34:26 +0000
Message-ID: <388974.rc2055435076@nixpkgs.nixlore.dev>
In-Reply-To: <388974.rc2055420126@nixpkgs.nixlore.dev>
References: <388974@nixpkgs.nixlore.dev> <388974.rc2055420126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388974#discussion_r2055435076
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwertone/package.nix b/pkgs/by-name/qw/qwertone/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "qwertone";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.com";
> +    owner = "azymohliad";
> +    repo = "qwertone";
> +    tag = "v${version}";

It is considered a best practice as it also removes the need for `rec`, but I will not block you on it

(especially not blocking because buildRustPackage only recently got the ability to use finalAttrs, so there might a treewide PR eventually as many packages still use rec for the version)
