From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Tue, 06 May 2025 18:31:28 +0000
Message-ID: <401584.rc2076042960@nixpkgs.nixlore.dev>
In-Reply-To: <401584.rc2076035247@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.rc2076035247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2076042960
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    export ECM_DIR=${kdePackages.extra-cmake-modules}
> +    export Qt6Keychain_DIR=${kdePackages.qtkeychain}
> +  '';
> +  buildInputs =
> +    [
> +      kdePackages.qtbase
> +      kdePackages.qtdeclarative
> +      kdePackages.qt6ct

Because those are themes and they should be installed globally, not added to every application's wrapper.
