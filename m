From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 05:59:47 +0000
Message-ID: <396416.rc2030047943@nixpkgs.nixlore.dev>
In-Reply-To: <396416.patch.994274e7a567@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.patch.994274e7a567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030047943
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -540,7 +540,7 @@ mkDerivation (finalAttrs: {
>  
>    meta = meta // {
>      broken = withNativeCompilation && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
> -    knownVulnerabilities = lib.optionals (lib.versionOlder version "30") [
> +    knownVulnerabilities = lib.optionals (lib.versionOlder version "30" && variant != "macport") [

It is better to delete this `meta.knownVulnerabilities` and add **suitable** `meta.knownVulnerabilities` for `emacs28-macport`.  I think just saying `emacs28-macport` has several CVEs is enough.  If you want to list **all** CVEs for `emacs28-macport`, you may find [my comment][1] helpful.

[1]: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020050242
