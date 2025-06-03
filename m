From: "DutchGerman" <DutchGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.weasyprint: cleanup, mark as broken on darwin
Date: Tue, 03 Jun 2025 12:17:46 +0000
Message-ID: <412183.rc2123640460@nixpkgs.nixlore.dev>
In-Reply-To: <412183.rc2115376264@nixpkgs.nixlore.dev>
References: <412183@nixpkgs.nixlore.dev> <412183.rc2115376264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412183#discussion_r2123640460
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -107,5 +111,10 @@ buildPythonPackage rec {
>      homepage = "https://weasyprint.org/";
>      license = lib.licenses.bsd3;
>      teams = [ lib.teams.apm ];
> +    badPlatforms = [
> +      # Fatal Python error: Segmentation fault
> +      # "...weasyprint/pdf/fonts.py", line 221 in _harfbuzz_subset
> +      lib.systems.inspect.patterns.isDarwin
> +    ];

I see, it's still on `staging` (https://nixpk.gs/pr-tracker.html?pr=406734). We might want to check if this is still needed when it hits `master`
