From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gettext: adopt and update
Date: Wed, 22 May 2024 22:34:07 +0000
Message-ID: <299647.rc1610745988@nixpkgs.nixlore.dev>
In-Reply-To: <299647.rc1606224678@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev> <299647.rc1606224678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647#discussion_r1610745988
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    # fix reproducibile output, in particular in the grub2 build
> +    # https://savannah.gnu.org/bugs/index.php?59658
> +    ./002-msginit-do-not-use-pot-creation-date.patch
> +  ]
> +  ++ lib.optionals enableCoreServices [
> +    # prevent infinite recursion for the darwin stdenv
> +    ./003-revert-avoid-crash-on-macos-14.patch
> +  ];

I will wait your modifications before migrating this, since I don't and I won't have a Darwin machine.
