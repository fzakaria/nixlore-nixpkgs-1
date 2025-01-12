From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: init at 5.8.3
Date: Sun, 12 Jan 2025 16:32:22 +0000
Message-ID: <368375.rc1912487984@nixpkgs.nixlore.dev>
In-Reply-To: <368375.patch.2def2f2591a3@nixpkgs.nixlore.dev>
References: <368375@nixpkgs.nixlore.dev> <368375.patch.2def2f2591a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368375#discussion_r1912487984
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +            # (with it, it causes the application to not be seen by the app launcher)
> +            # https://github.com/AyuGram/AyuGramDesktop/blob/5566a8ca0abe448a7f1865222b64b68ed735ee07/Telegram/SourceFiles/platform/linux/specific_linux.cpp#L455
> +            ''
> +              substituteInPlace lib/xdg/com.ayugram.desktop.desktop \
> +                --replace-fail "DESKTOPINTEGRATION=1 " ""
> +            ''
> +        +
> +          # Since we aren't in Flatpak, "DBusActivatable" has no unit to

I'm perhaps a bit too late here but this comment isn't accurate, DBusActivatable has nothing to do with flatpak and you don't need a unit (is this referring to a systemd unit?) for it. If it fails to start with this option set, it means there are deeper problems with system integration.
