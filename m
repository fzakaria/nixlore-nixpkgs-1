From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: restore db migrations
Date: Sun, 31 Mar 2024 13:57:33 +0000
Message-ID: <300228.rc1545679247@nixpkgs.nixlore.dev>
In-Reply-To: <300228.rc1545591971@nixpkgs.nixlore.dev>
References: <300228@nixpkgs.nixlore.dev> <300228.rc1545591971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300228#discussion_r1545679247
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -26,6 +26,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      patches = [
>        # The webroot is hardcoded as ./wwwroot
>        ./change-webroot.diff
> +      # Upstream removes database migrations between versions
> +      # Restore them to avoid breaking on updates
> +      # On update: check if more migrations need to be restored!
> +      ./restore-migrations.diff

I added the range but adjusted the wording to make more clear that the v0.7.9 migrations themselves are not included in the patch.
