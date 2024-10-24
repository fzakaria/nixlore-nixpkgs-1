From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 18:58:19 +0000
Message-ID: <350751.rc1815565826@nixpkgs.nixlore.dev>
In-Reply-To: <350751.rc1815329850@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.rc1815329850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1815565826
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
> @@ -23,10 +23,13 @@ pnpmConfigHook() {
>      pnpm config set store-dir "$STORE_PATH"
>  
>      echo "Installing dependencies"
> -
> -    if [[ -n "$pnpmWorkspace" ]]; then

> There's an assert to guard for it in the fetchdeps default.nix, so pnpmWorkspace should never reach the script.

If I understand correctly, that assertion is only done for the `pnpmDeps` (fixed-output) derivation, and not the main derivation that uses these `pnpmDeps`.
