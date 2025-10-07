From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 07 Oct 2025 00:40:26 +0000
Message-ID: <266880.rc2409038716@nixpkgs.nixlore.dev>
In-Reply-To: <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.patch.c70a1e268dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r2409038716
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    owner = "docusealco";
> +    repo = "docuseal";
> +    rev = version;
> +    hash = "sha256-sKvD89hQRAVZ7r7Gdn6rZrFXh+P6gctR6C5AewcK4QU=";
> +    # https://github.com/docusealco/docuseal/issues/505#issuecomment-3153802333
> +    postFetch = "rm $out/db/schema.rb";
> +  };
> +  meta = with lib; {

Don't use `with lib;` on the meta attrset, or attrsets in general as it can shadow variables and possibly increase eval times.
