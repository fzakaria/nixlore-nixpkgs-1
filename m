From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xscreensaver: Add service module and suid wrapper patch
Date: Thu, 16 Nov 2023 17:18:45 +0000
Message-ID: <267697.rc1396078205@nixpkgs.nixlore.dev>
In-Reply-To: <267697.rc1394464554@nixpkgs.nixlore.dev>
References: <267697@nixpkgs.nixlore.dev> <267697.rc1394464554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267697#discussion_r1396078205
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xscreensaver/xscreensaver-wrapper-prefix.patch b/pkgs/by-name/xs/xscreensaver/xscreensaver-wrapper-prefix.patch
> @@ -0,0 +1,32 @@
> [...]
> + {
> ++  static const char *wrapper_path = NIXOS_WRAPPER_PREFIX;
> +   static const char *def_path = DEFAULT_PATH_PREFIX;
> +   const char *opath = getenv("PATH");
> +   char *npath;
> +   if (! opath) opath = "/bin:/usr/bin";  /* WTF */
> +-  npath = (char *) malloc(strlen(def_path) + strlen(opath) + 20);
> ++  npath = (char *) malloc(strlen(wrapper_path) + strlen(def_path) + strlen(opath) + 24);

Yeah I guess it's never come up as it's in a lot of places in the code (e.g. margins of varying lengths). Given that, someone probably would need to ping jwz about it if it was a major concern :slightly_smiling_face: 

(PS: Happy with bumping this to 32 (28+4) if yall think it might be a good idea.)
