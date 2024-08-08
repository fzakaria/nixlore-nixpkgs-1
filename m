From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: fix executable path in desktop file
Date: Thu, 08 Aug 2024 18:20:29 +0000
Message-ID: <333252.rc1710053114@nixpkgs.nixlore.dev>
In-Reply-To: <333252.patch.d43b5f6caf19@nixpkgs.nixlore.dev>
References: <333252@nixpkgs.nixlore.dev> <333252.patch.d43b5f6caf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333252#discussion_r1710053114
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -428,6 +428,12 @@ self: super: {
>        # (this should be possible by also taking PREFIX into account).
>        ./patches/git-annex-no-usr-prefix.patch
>      ];
> +
> +    postPatch = ''
> +      substituteInPlace Makefile \
> +        --replace-fail 'InstallDesktopFile $(PREFIX)/bin/git-annex' \
> +                       'InstallDesktopFile $(DESTDIR)$(PREFIX)/bin/git-annex'

Desktop files should not contain absolute paths.

```suggestion
                       'InstallDesktopFile git-annex'
```

See #308324 for more information.
