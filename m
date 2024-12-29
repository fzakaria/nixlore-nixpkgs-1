From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 29 Dec 2024 17:25:47 +0000
Message-ID: <367433.rc1899167426@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899161320@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899161320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1899167426
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -143,16 +185,26 @@ let
> [...]
> -          throw new \RuntimeException(sprintf(
> -            "Cannot start Nextcloud, secret file %s set by NixOS doesn't seem to "
> -            . "exist! Please make sure that the file exists and has appropriate "
> -            . "permissions for user & group 'nextcloud'!",
> -            $file
> +      function nix_read_secret($credential_name) {
> +        $credentials_directory = getenv("CREDENTIALS_DIRECTORY");
> +        if (strlen($credentials_directory) === 0) {

Sure, I'm not really familiar with the language and the internet was a bit weary about the bool cast matching for more than just empty string.
