From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 13:31:28 +0000
Message-ID: <265959.rc1477065750@nixpkgs.nixlore.dev>
In-Reply-To: <265959.rc1477063296@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.rc1477063296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477065750
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openrefine/default.nix b/pkgs/applications/science/misc/openrefine/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  installPhase = let
> +    gitProperties = writeText "git.properties" (builtins.toJSON {
> +      "git.build.version" = version;
> +      "git.branch" = "none";
> +      "git.build.time" = "1970-01-01T00:00:00+0000";
> +      "git.commit.id.abbrev" = "none";
> +      "git.commit.id.describe" = "none";
> +    });

Again, from memory, the build process is weird and inspects this file in some way - this was my way of stopping it.
