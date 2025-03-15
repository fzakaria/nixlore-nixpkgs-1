From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Sat, 15 Mar 2025 16:35:06 +0000
Message-ID: <364135.rc1997046599@nixpkgs.nixlore.dev>
In-Reply-To: <364135.rc1996354748@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev> <364135.rc1996354748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#discussion_r1997046599
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinchflat.nix b/nixos/modules/services/misc/pinchflat.nix
> @@ -0,0 +1,162 @@
> [...]
> +      }
> +    ];
> +
> +    systemd.services.pinchflat = {
> +      description = "pinchflat";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [

Yes, this is the part I don't understand.
If the package is usable *without* installing additional packages, you wouldn't need to add the packages here.

If I remember correctly, runtimeDeps is more about libraries, and not applications. To make applications available on $PATH you would usually use makeWrapper / wrapProgram.
