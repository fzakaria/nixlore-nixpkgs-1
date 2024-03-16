From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sat, 16 Mar 2024 04:01:53 +0000
Message-ID: <296321.rc1527063311@nixpkgs.nixlore.dev>
In-Reply-To: <296321.patch.25af398f885b@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.patch.25af398f885b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527063311
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build
> @@ -0,0 +1,406 @@
> [...]
> +iokit = dependency('appleframeworks', modules : 'IOKit')
> +kernel = declare_dependency(include_directories : '@kernel@/Library/Frameworks/Kernel.framework/Headers/')
> +open_directory = dependency('appleframeworks', modules : 'OpenDirectory')
> +
> +## Libraries
> +ncurses = cc.find_library('ncurses')
> +openbsm = cc.find_library('bsm')
> +pam = cc.find_library('pam')

i thought that find library looks for things in normal system places, like /, but dependency will use pkg-config and cmake (if available).
