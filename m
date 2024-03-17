From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 00:33:08 +0000
Message-ID: <296321.rc1527381126@nixpkgs.nixlore.dev>
In-Reply-To: <296321.rc1527100679@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.rc1527100679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527381126
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build
> @@ -0,0 +1,425 @@
> [...]
> +# Requires private IOKit APIs
> +# executable('nvram', install : true, sources : 'nvram/nvram.c')
> +
> +custom_target(
> +	'pagesize',
> +	capture : true,
> +	# Replace hard-coded, impure system paths with the output path in the store.
> +	command : [ sed, '-e', 's|PATH=[^;]*|PATH="@out@/bin"|', '@INPUT@' ],

Done.
