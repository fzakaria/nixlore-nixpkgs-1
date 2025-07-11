From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Fri, 11 Jul 2025 09:01:27 +0000
Message-ID: <424105.rc2200131329@nixpkgs.nixlore.dev>
In-Reply-To: <424105.rc2200102186@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev> <424105.rc2200102186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#discussion_r2200131329
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin/default.nix b/pkgs/development/compilers/temurin/default.nix
> @@ -0,0 +1,445 @@
> [...]
> +          else
> +            "macosx-x86_64-server-release";
> +        aarch64-darwin =
> +          if featureVersion == "11" then
> +            "macosx-aarch64-normal-server-release"
> +          else
> +            "macosx-aarch64-server-release";
> +      };

Yes it is explicit... but there are plenty of duplicated things. Don't you think we should strive for conciseness and avoid duplicating conditions and strings?
