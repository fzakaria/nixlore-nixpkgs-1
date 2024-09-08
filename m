From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Sun, 08 Sep 2024 13:19:01 +0000
Message-ID: <339197.rc1749230664@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1747749061@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1747749061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1749230664
X-GitHub-Login: rollf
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

Thank you for looking into this! Your suggestions (`gradleUpdateTask`) works fine. It is much better than a not-so-future-proof patch.
