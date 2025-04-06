From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.1 -> 29.4
Date: Sun, 06 Apr 2025 08:27:31 +0000
Message-ID: <396416.rc2030079649@nixpkgs.nixlore.dev>
In-Reply-To: <396416.rc2030047943@nixpkgs.nixlore.dev>
References: <396416@nixpkgs.nixlore.dev> <396416.rc2030047943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396416#discussion_r2030079649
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

Oh, I was only thinking about the unstable branch.  Taking the stable branch into consideration, ~this change is fine as is.  No need to change it~, maybe we should keep `meta.knownVulnerabilities` here and then set `meta.knownVulnerabilities = [ ]` for `emacs29-macport`.
