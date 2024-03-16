From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sat, 16 Mar 2024 05:37:52 +0000
Message-ID: <296321.rc1527100679@nixpkgs.nixlore.dev>
In-Reply-To: <296321.patch.25af398f885b@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.patch.25af398f885b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527100679
X-GitHub-Login: ghost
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

can this be done in the the postPatch phase? modifying source in the nix files or patches is pretty common but putting it in the meson file seems non-standard.
