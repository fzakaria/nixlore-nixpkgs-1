From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Fri, 06 Sep 2024 21:44:06 +0000
Message-ID: <339197.rc1747749061@nixpkgs.nixlore.dev>
In-Reply-To: <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1747749061
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,102 @@
> [...]
> -  dontUnpack = true;
> +  mitmCache = gradle.fetchDeps {
> +    inherit (finalAttrs) pname;
> +    data = ./deps.json;
> +  };
> +  __darwinAllowLocalNetworking = true;
> +
> +  patches = [ ./add-build-dependencies.patch ];

The default update task simply downloads every dependency, but additional dependencies may be added during the build process (it's called detached configurations). You can either work around the issue by getting rid of the Gradle code that uses detached configurations, make the update script run use these configurations by running a full build.

For the former approach, you'd have to locate the code that uses detached configurations. For example, for an app using Launch4j you'd have to build a jar instead of a bash wrapper and wrap it manually. 

For the latter approach, you can just do

```suggestion
  gradleUpdateTask = "pack";
```
