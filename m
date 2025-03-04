From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-studio: 1.1.7 -> 3.0.6 + fixes
Date: Tue, 04 Mar 2025 18:18:25 +0000
Message-ID: <383768.rc1979981737@nixpkgs.nixlore.dev>
In-Reply-To: <383768.rc1966606569@nixpkgs.nixlore.dev>
References: <383768@nixpkgs.nixlore.dev> <383768.rc1966606569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383768#discussion_r1979981737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-studio/package.nix b/pkgs/by-name/se/serial-studio/package.nix
> @@ -2,34 +2,44 @@
> [...]
> +    qt6.qtconnectivity
> +    qt6.qttools
> +    qt6.qtserialport
> +    qt6.qtpositioning
> +  ];
> +
> +  patches = [
> +    ./0001-CMake-Deploy-Fix.patch

This shouldn't be nix specific though. Maybe the qt_generate_deploy_qml_app_script, I am not sure about that but the other changes are just fixes that you can install the files to a custom prefix. I am not sure if the cmake docs has proper examples for that.
