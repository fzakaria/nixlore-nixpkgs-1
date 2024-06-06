From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkman: 1.5.4 -> 2.0.1
Date: Thu, 06 Jun 2024 20:42:41 +0000
Message-ID: <317486.rc1630212985@nixpkgs.nixlore.dev>
In-Reply-To: <317486.patch.cb9a16d3b04e@nixpkgs.nixlore.dev>
References: <317486@nixpkgs.nixlore.dev> <317486.patch.cb9a16d3b04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317486#discussion_r1630212985
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
> @@ -1,29 +1,38 @@
> [...]
> -      --replace "/usr/bin/darkman" "$out/bin/darkman"
> +      --replace-fail "/usr/bin/darkman" "$out/bin/darkman"
>      substituteInPlace contrib/dbus/nl.whynothugo.darkman.service \
> -      --replace "/usr/bin/darkman" "$out/bin/darkman"
> +      --replace-fail "/usr/bin/darkman" "$out/bin/darkman"
>      substituteInPlace contrib/dbus/org.freedesktop.impl.portal.desktop.darkman.service \
> -      --replace "/usr/bin/darkman" "$out/bin/darkman"
> +      --replace-fail "/usr/bin/darkman" "$out/bin/darkman"

The quotes in these paths aren't needed, both /usr/bin/darkman and $out/bin/darkman
