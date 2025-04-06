From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 08:09:12 +0000
Message-ID: <396416.rc2030075343@nixpkgs.nixlore.dev>
In-Reply-To: <396416.rc2030047943@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.rc2030047943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030075343
X-GitHub-Login: archer-65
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

Maybe it is better to have both this and `emacs28-macport`, instead of just the latter
