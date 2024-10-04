From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Fri, 04 Oct 2024 00:11:35 +0000
Message-ID: <346043.rc1786959420@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.c5c276b6cbfa@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.c5c276b6cbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786959420
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/meson.build.in
> @@ -0,0 +1,61 @@
> [...]
> +    include_directories : 'migcom.tproj',
> +    install : true,
> +    install_dir : get_option('libexecdir'),
> +    sources : [
> +        'migcom.tproj/error.c',
> +        'migcom.tproj/global.c',
> +        # Redundant file that’s not actually used. Trying to compile it results in compile errors.
> +        # 'migcom.tproj/handler.c',

There are a few like that. I wish Apple would give us more of the files we need and fewer of the files we don’t.
