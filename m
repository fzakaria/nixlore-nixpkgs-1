From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: Link Puppeteer to Chromium
Date: Mon, 15 Jan 2024 08:36:20 +0000
Message-ID: <272592.rc1452062291@nixpkgs.nixlore.dev>
In-Reply-To: <272592.patch.44896b15cb8c@nixpkgs.nixlore.dev>
References: <272592@nixpkgs.nixlore.dev> <272592.patch.44896b15cb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272592#discussion_r1452062291
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
> @@ -60,17 +62,40 @@ stdenv.mkDerivation rec {
> [...]
> +      azure_app_id_uri=4fbf61f5-7302-42e5-9585-b18ad0e4649d
> +      azure_default_username=user@example.org
> +      azure_default_role_arn=
> +      azure_default_duration_hours=1
> +      azure_default_remember_me=false
> +      EOF
> +
> +      ! ${lib.getExe pkgs.aws-azure-login} --profile=my-profile 2> stderr

Use `finalAttrs.finalPackage` instead of `pkgs.aws-azure-login` which will always gives you correct package even when overriding.
