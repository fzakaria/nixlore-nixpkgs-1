From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.2.16
Date: Tue, 25 Feb 2025 22:32:38 +0000
Message-ID: <378952.rc1970636155@nixpkgs.nixlore.dev>
In-Reply-To: <378952.rc1969909646@nixpkgs.nixlore.dev>
References: <378952@nixpkgs.nixlore.dev> <378952.rc1969909646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378952#discussion_r1970636155
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    done
> +  '';
> +
> +  passthru.updateScript = writeScript "update-hey-mail" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p common-updater-scripts curl jq
> +
> +    set -eu -o pipefail

You are right. Maybe switch to `writeShellScript` then?
