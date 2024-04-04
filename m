From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Thu, 04 Apr 2024 16:41:03 +0000
Message-ID: <300917.rc1552057718@nixpkgs.nixlore.dev>
In-Reply-To: <300917.patch.96659af19707@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.patch.96659af19707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1552057718
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-frontend/package.nix b/pkgs/by-name/cr/crabfit-frontend/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  nodejs,
> +  yarn,
> +  fixup_yarn_lock,
> +  google-fonts,
> +  api_url ? "http://127.0.0.1:3000",
> +  frontend_url ? "crab.fit",

I see why your adding the url as a option parameter, but it's somewhat ugly because everyone will have to rebuild the package. And it would be preferable to patch some way of passing this as some kind of runtime option like a env var or in a configuration file.
