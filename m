From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 13:10:27 +0000
Message-ID: <265959.rc1477063296@nixpkgs.nixlore.dev>
In-Reply-To: <265959.patch.272f7bb1f4d0@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.patch.272f7bb1f4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477063296
X-GitHub-Login: das-g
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

Is setting these to constant values _the right way™_ to achieve reproducibility, or should we patch `pom.xml` with
```xml
       <properties>
         <project.build.outputTimestamp>2023-01-01T00:00:00Z</project.build.outputTimestamp>
       </properties>
```
instead, as described in the Maven [Guide to Configuring for Reproducible Builds](https://maven.apache.org/guides/mini/guide-reproducible-builds.html#how-do-i-configure-my-maven-build)?

If it is indeed the right way, doesn't Nix or stdenv.lib or so provide `"1970-01-01T00:00:00+0000"` as a constant somewhere, considering that it's probably needed at more than one place?
