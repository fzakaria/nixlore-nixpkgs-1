From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:36:55 +0000
Message-ID: <286522.rc1478720043@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478606684@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478606684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478720043
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kconfigwidgets/default.nix b/pkgs/kde/frameworks/kconfigwidgets/default.nix
> @@ -0,0 +1,9 @@
> +{
> +  mkKdeDerivation,
> +  qttools,
> +}:
> +mkKdeDerivation {
> +  pname = "kconfigwidgets";
> +
> +  extraBuildInputs = [qttools];

It's in buildInputs when building a Qt Designer plugin that will link against Qt Designer libs, and it's in nativeBuildInputs when building translations, that require the tools on the host.
