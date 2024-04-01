From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Mon, 01 Apr 2024 14:57:40 +0000
Message-ID: <296718.rc1546416047@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1546416047
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,557 @@
> [...]
> +
> +          script = ''
> +            # substitute the settings file by environment variables
> +            # in this case read from EnvironmentFile
> +            rm -f '${settingsFile cfg}'
> +            old_umask=$(umask)
> +            umask 0177
> +            ${lib.getExe pkgs.envsubst} \

Nit: Since this is a separate service now it may be best to just put these tools into `path`.
