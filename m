From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xscreensaver: Add service module and suid wrapper patch
Date: Thu, 16 Nov 2023 08:05:21 +0000
Message-ID: <267697.rc1395294792@nixpkgs.nixlore.dev>
In-Reply-To: <267697.rc1394464554@nixpkgs.nixlore.dev>
References: <267697@nixpkgs.nixlore.dev> <267697.rc1394464554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267697#discussion_r1395294792
X-GitHub-Login: 7c6f434c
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

Now I can't help wondering if 20 is _less_ than intended: something with UTF-32 default would need 28 bytes just for «PATH=», «:», and final `\0`. Of course, we all hope this doesn't exist and it was just UTF-16 + a bit of margin…
