From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Tue, 11 Mar 2025 08:04:41 +0000
Message-ID: <387642.rc1988635660@nixpkgs.nixlore.dev>
In-Reply-To: <387642.rc1988570953@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev> <387642.rc1988570953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#discussion_r1988635660
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/load-extended-modules.patch b/pkgs/servers/mail/dovecot/load-extended-modules.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/src/config/config-parser.h
> ++++ b/src/config/config-parser.h
> +@@ -1,7 +1,7 @@
> + #ifndef CONFIG_PARSER_H
> + #define CONFIG_PARSER_H
> + 
> +-#define CONFIG_MODULE_DIR MODULEDIR"/settings"
> ++#define CONFIG_MODULE_DIR "/run/current-system/sw/lib/dovecot/modules/settings"

I also wroted the dovecot mailing list about it, maybe they can help. Then it will work to remove this patch.
