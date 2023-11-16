From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xscreensaver: Add service module and suid wrapper patch
Date: Thu, 16 Nov 2023 17:05:18 +0000
Message-ID: <267697.rc1396061412@nixpkgs.nixlore.dev>
In-Reply-To: <267697.rc1395676302@nixpkgs.nixlore.dev>
References: <267697@nixpkgs.nixlore.dev> <267697.rc1395676302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267697#discussion_r1396061412
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xscreensaver/xscreensaver-wrapper-prefix.patch b/pkgs/by-name/xs/xscreensaver/xscreensaver-wrapper-prefix.patch
> @@ -0,0 +1,32 @@
> [...]
> +   const char *opath = getenv("PATH");
> +   char *npath;
> +   if (! opath) opath = "/bin:/usr/bin";  /* WTF */
> +-  npath = (char *) malloc(strlen(def_path) + strlen(opath) + 20);
> ++  npath = (char *) malloc(strlen(wrapper_path) + strlen(def_path) + strlen(opath) + 24);
> +   strcpy (npath, "PATH=");
> ++  if (wrapper_path && *wrapper_path)
> ++    {

Yep; you can also see the same style in `hack_environment` in [`driver/demo-Gtk.c`](https://github.com/Zygo/xscreensaver/blob/master/driver/demo-Gtk.c#L3711-L3726) which is where this code was derived.

(Note that I didn't patch `demo-Gtk.c` as it seems that it's only used for demos and not `xscreensaver` or `xscreensaver-auth`).
