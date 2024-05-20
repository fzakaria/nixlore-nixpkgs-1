From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gettext: adopt and update
Date: Mon, 20 May 2024 04:16:39 +0000
Message-ID: <299647.rc1606224678@nixpkgs.nixlore.dev>
In-Reply-To: <299647.patch.ad3dca203009@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev> <299647.patch.ad3dca203009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647#discussion_r1606224678
X-GitHub-Login: reckenrode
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

```suggestion
  ];
  
  propagatedBuildInputs = lib.optionals enableCoreServices [
    # prevent infinite recursion for the darwin stdenv
    ./003-revert-avoid-crash-on-macos-14.patch
  ];
```
