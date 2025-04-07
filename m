From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Mon, 07 Apr 2025 20:17:32 +0000
Message-ID: <392544.rc2031948958@nixpkgs.nixlore.dev>
In-Reply-To: <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev> <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#discussion_r2031948958
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
> @@ -2,50 +2,148 @@
> [...]
> +      hash = "sha256-BXcbNUyu20f3N146v6v9cpjSj5CwuDtesp6lAqOK2KY=";
> +    })
> +
> +    # 26-03-2025: There is an off-by-one error in the test/CMakeLists.txt
> +    # 26-03-2025: that causes the tests to attempt to run disabled Luksan solver code,
> +    # 26-03-2025: which in turn causes the test suite to fail.
> +    # 26-03-2025: See https://github.com/stevengj/nlopt/pull/605
> +    (fetchpatch {

patches in nixpkgs are the license of the thing they are patching. Luksan has a different license than the rest of the project. Maybe this patch should be conditional on luksan stuff?
