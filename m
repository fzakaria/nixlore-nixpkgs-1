From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyra-cursors: init at 0-unstable-2021-12-04
Date: Wed, 23 Oct 2024 08:10:11 +0000
Message-ID: <308515.rc1812139961@nixpkgs.nixlore.dev>
In-Reply-To: <308515.patch.aadaa13a0ec0@nixpkgs.nixlore.dev>
References: <308515@nixpkgs.nixlore.dev> <308515.patch.aadaa13a0ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308515#discussion_r1812139961
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyra-cursors/package.nix b/pkgs/by-name/ly/lyra-cursors/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  selectedStyles =
> +    if (styles == [ ]) then
> +      validStyles
> +    else
> +      let unknown = lib.subtractLists validStyles styles; in
> +      if (unknown != [ ]) then
> +        throw "Unknown style(s): ${lib.concatStringsSep " " unknown}"
> +      else styles;

Is the complexity of the customization point here worthwhile? The AUR package in the fork simply builds all these styles, which seems like a simpler option to me. Hydra will handle doing the build for users, anyway, so it would make things slower for most users to customize this.
