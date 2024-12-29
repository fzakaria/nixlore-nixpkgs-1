From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 29 Dec 2024 16:38:39 +0000
Message-ID: <367433.rc1899161320@nixpkgs.nixlore.dev>
In-Reply-To: <367433.patch.2ce1e841032e@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.patch.2ce1e841032e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1899161320
X-GitHub-Login: Ma27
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

This one looks a little awkward: wouldn't `if (!$credentials_directory)` be sufficient?
https://www.php.net/manual/en/function.getenv.php says it'd return `false` anyways if the env var doesn't exist (and an empty var would also match here).
