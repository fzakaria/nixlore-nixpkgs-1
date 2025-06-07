From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Sat, 07 Jun 2025 13:06:59 +0000
Message-ID: <389114.rc2133822528@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2133822528
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,309 @@
> [...]
> +          -o '${settingsFile}' \
> +          -i '${settingsFileUnsubstituted}'
> +        umask $old_umask
> +
> +        ${pkgs.envsubst}/bin/envsubst \
> +          -o '${registrationFile}' \
> +          -i '${registrationFileUnsubstituted}'
> +        chmod 644 ${registrationFile}

Why is this `644`? Shouldn't synapse be able to read it already because of the supplementary group definition?
