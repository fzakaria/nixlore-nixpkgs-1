From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Tue, 04 Jun 2024 23:44:54 +0000
Message-ID: <313420.rc1626753162@nixpkgs.nixlore.dev>
In-Reply-To: <313420.rc1623455440@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev> <313420.rc1623455440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#discussion_r1626753162
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -1,34 +1,59 @@
> [...]
>  assert dmenuSupport -> x11Support || waylandSupport;
> -assert dmenuSupport && x11Support
> -  -> dmenu != null && xdotool != null;
> -assert dmenuSupport && waylandSupport
> -  -> dmenu-wayland != null && ydotool != null;
> -
> +assert dmenuSupport && x11Support -> dmenu != null && xdotool != null;
> +assert dmenuSupport && waylandSupport -> dmenu-wayland != null && ydotool != null;

Removed the unneeded assertions. This is done on a separate commit just for the review: If approved, it will be squashed.
