From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magento-cloud: init at 1.46.1
Date: Thu, 09 Jan 2025 18:25:28 +0000
Message-ID: <372239.rc1909267395@nixpkgs.nixlore.dev>
In-Reply-To: <372239.rc1909198001@nixpkgs.nixlore.dev>
References: <372239@nixpkgs.nixlore.dev> <372239.rc1909198001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372239#discussion_r1909267395
X-GitHub-Login: piotrkwiecinski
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

I still won't be able to use `versionCheckHook` because environment variables are not passed to it: https://github.com/NixOS/nixpkgs/blob/269d8608343bfedf649232491a3ac3f73b359a15/doc/hooks/versionCheckHook.section.md#versioncheckhook-versioncheckhook

> It does so in a clean environment (using env --ignore-environment), and it checks for the ${version} string in both the stdout and the stderr of the command. It will report to you in the build log the output it received and it will fail the build if it failed to find ${version}.
