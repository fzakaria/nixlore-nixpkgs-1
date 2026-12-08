From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Tue, 08 Dec 2026 15:15:53 +0000
Message-ID: <599227.rc4842975605@nixpkgs.nixlore.dev>
In-Reply-To: <599227.rc4842330071@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev> <599227.rc4842330071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#discussion_r4842975605
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208151553.TjafwtaOiP2aE_W9fmN93F9-YQgGG_F8bI7XiCrWwTo@z>

> diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
> @@ -1,32 +1,276 @@
> [...]
> +  strictDeps = true;
> +
> +  # At the moment there is a hard requirement for the executable to be in the game directory, which breaks with the nix store.
> +  # Until this has changed upstream, patch out that requirement.
> +  postPatch = ''
> +    substituteInPlace launcher/launcher/launcher.cxx \
> +      --replace-fail 'path d (self_path ().parent_path ());' \
> +                     'path d (current_path ());'

I think this is quite nice and self contained but I can put it in a patch file if you would like.
