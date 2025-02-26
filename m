From: "peret" <peret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.2.16
Date: Wed, 26 Feb 2025 20:59:49 +0000
Message-ID: <378952.rc1972403233@nixpkgs.nixlore.dev>
In-Reply-To: <378952.rc1969909646@nixpkgs.nixlore.dev>
References: <378952@nixpkgs.nixlore.dev> <378952.rc1969909646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378952#discussion_r1972403233
X-GitHub-Login: peret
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

I tried that just now and it breaks the update-script, since the `update-source-version` command cannot be found anymore.
My understanding is, that `writeShellScript`does the same as `writeScript`, but adds this shebang line at the beginning:
```
#!${runtimeShell}
```

runtimeShell seems to be bash, but for this script to work it needs to be executed by nix-shell. So using `writeShellScript` here does not work. Please let me know if I'm misunderstanding something.
