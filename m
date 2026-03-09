From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.graspologic: fix build; python312Packages.graspologic-native: init at 1.2.1
Date: Mon, 09 Mar 2026 03:14:38 +0000
Message-ID: <325268.rc2902978171@nixpkgs.nixlore.dev>
In-Reply-To: <325268.patch.bbf2e779fe14@nixpkgs.nixlore.dev>
References: <325268@nixpkgs.nixlore.dev> <325268.patch.bbf2e779fe14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325268#discussion_r2902978171
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graspologic-native/default.nix b/pkgs/development/python-modules/graspologic-native/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "graspologic-org";
> +    repo = "graspologic-native";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-fgiBUzYBerYX59uj+I0Yret94vA+FpQK+MckskCBqj4=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };

Please ask upstream to commit the lock file.
