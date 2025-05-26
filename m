From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibooteditor: init at 1.5.3
Date: Mon, 26 May 2025 06:58:27 +0000
Message-ID: <411030.rc2106685654@nixpkgs.nixlore.dev>
In-Reply-To: <411030.patch.28127a96f06c@nixpkgs.nixlore.dev>
References: <411030@nixpkgs.nixlore.dev> <411030.patch.28127a96f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411030#discussion_r2106685654
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efibooteditor/package.nix b/pkgs/by-name/ef/efibooteditor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --replace-fail "1.0" ${finalAttrs.version}
> +  '';
> +
> +  env.BUILD_VERSION = "v${finalAttrs.version}";
> +  cmakeBuildType = "MinSizeRel";
> +  cmakeFlags = [
> +    "-DQT_VERSION_MAJOR=6"
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"

You should not need this as cmake is supposed to set it for you. Not sure why it's here
