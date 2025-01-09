From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magento-cloud: init at 1.46.1
Date: Thu, 09 Jan 2025 18:34:19 +0000
Message-ID: <372239.rc1909276550@nixpkgs.nixlore.dev>
In-Reply-To: <372239.rc1909198001@nixpkgs.nixlore.dev>
References: <372239@nixpkgs.nixlore.dev> <372239.rc1909198001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372239#discussion_r1909276550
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

I could move adding home to preCheck as you mentioned:

```
  preInstallCheck = ''
    export HOME=$TMPDIR
  '';

  # Workaround for "Fatal error: Uncaught RuntimeException: Could not determine home directory"
  # Don't use versionCheckHook for this package. It cannot inject environment variables.
  installCheckPhase = ''
    runHook preInstallCheck

    if [[ "$("$out/bin/magento-cloud" --version)" =~ "${finalAttrs.version}" ]]; then
      echo '${finalAttrs.pname} version check passed.'
    else
      echo '${finalAttrs.pname} version check failed.'
      return 1
    fi

    runHook postInstallCheck
  '';
```
If it makes it cleaner.
