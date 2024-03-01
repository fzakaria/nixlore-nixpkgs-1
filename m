From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: init at 1.6.1
Date: Fri, 01 Mar 2024 02:02:08 +0000
Message-ID: <292014.rc1508398637@nixpkgs.nixlore.dev>
In-Reply-To: <292014.patch.a9bebf8eb55f@nixpkgs.nixlore.dev>
References: <292014@nixpkgs.nixlore.dev> <292014.patch.a9bebf8eb55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292014#discussion_r1508398637
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    nativeBuildInputs = [ moreutils jq ];
> +
> +    # npm complains of "invalid package". shrug. we can give it a version.
> +    preBuild = ''
> +      jq '.version = "${version}"' package.json | sponge package.json
> +    '';
> +
> +    # copy pasta from the Makefile upstream

Can you put a link to the line of Makefile upstream?
