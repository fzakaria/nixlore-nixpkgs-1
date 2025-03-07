From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Fri, 07 Mar 2025 01:22:26 +0000
Message-ID: <351056.rc1984265479@nixpkgs.nixlore.dev>
In-Reply-To: <351056.rc1978511851@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev> <351056.rc1978511851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1984265479
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
> @@ -1,49 +1,19 @@
>  #!/usr/bin/env nix-shell
>  #! nix-shell -i bash -p curl nix coreutils
> -set -euxo pipefail
> +set -euo pipefail

`-x` is useful as a "printf debugging" aid; however it is too verbose, especially when calculating branches (`if cond then statements fi`).
Since the script was working fine, I removed `-x`.
