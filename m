From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Sun, 02 Jun 2024 14:34:15 +0000
Message-ID: <313420.rc1623454300@nixpkgs.nixlore.dev>
In-Reply-To: <313420.patch.da02d4d2cc77@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev> <313420.patch.da02d4d2cc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#discussion_r1623454300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -1,34 +1,59 @@
> [...]
> +  xdotool ? null,
> +  dmenu ? null,
> +  x11Support ? !stdenv.isDarwin,
> +  dmenuSupport ? (x11Support || waylandSupport),
> +  waylandSupport ? false,
> +  wl-clipboard ? null,
> +  ydotool ? null,
> +  dmenu-wayland ? null,

```suggestion
  xclip,
  xdotool,
  dmenu,
  x11Support ? !stdenv.isDarwin,
  dmenuSupport ? (x11Support || waylandSupport),
  waylandSupport ? false,
  wl-clipboard,
  ydotool,
  dmenu-wayland,
```
Those are newer null unless you overwrite them on purpose and then you probably know what you are doing.
