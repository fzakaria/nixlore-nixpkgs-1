From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magento-cloud: init at 1.46.1
Date: Thu, 09 Jan 2025 17:24:49 +0000
Message-ID: <372239.rc1909198001@nixpkgs.nixlore.dev>
In-Reply-To: <372239.patch.e5aac1511b64@nixpkgs.nixlore.dev>
References: <372239@nixpkgs.nixlore.dev> <372239.patch.e5aac1511b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372239#discussion_r1909198001
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magento-cloud/package.nix b/pkgs/by-name/ma/magento-cloud/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  # Workaround for "Fatal error: Uncaught RuntimeException: Could not determine home directory"
> +  # Don't use versionCheckHook for this package. It cannot inject environment variables.
> +  installCheckPhase = ''
> +    if [[ "$(HOME="$(mktemp -d)" "$out/bin/magento-cloud" --version)" =~ "${finalAttrs.version}" ]]; then

You can override the `HOME` env. variable in a `preCheck` attribute. Look in `nixpkgs`, it's a common practice.
