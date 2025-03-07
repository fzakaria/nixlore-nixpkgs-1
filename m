From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.karney: init at 1.0.10
Date: Fri, 07 Mar 2025 23:45:34 +0000
Message-ID: <385993.rc1985852186@nixpkgs.nixlore.dev>
In-Reply-To: <385993.patch.3ff60d72fd35@nixpkgs.nixlore.dev>
References: <385993@nixpkgs.nixlore.dev> <385993.patch.3ff60d72fd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385993#discussion_r1985852186
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karney/default.nix b/pkgs/development/python-modules/karney/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    hypothesis
> +  ];
> +
> +  pythonImportsCheck = [ "karney" ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times by loading unnecessary children functions and values into eval context.
