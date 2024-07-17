From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 17 Jul 2024 09:21:50 +0000
Message-ID: <326372.rc1680726840@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1680647303@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1680647303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1680726840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    # LibreOffice needs all of these set to work properly
> +    export LIBREOFFICE_BIN_PATH=${libreoffice'}
> +    export FONTCONFIG_FILE=${fontsConf}
> +    export HOME=$(mktemp -d)
> +    export JAVA_HOME=${jre'}
> +  '';
> +
> +  # These tests fail with a panic, so disable them.

I tried to debug it locally and couldn't figure it out. Probably something related to the sandbox details. Maybe the chromium sandbox binary is not working or so?
