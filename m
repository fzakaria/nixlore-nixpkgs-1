From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 02:10:09 +0000
Message-ID: <296321.rc1527397371@nixpkgs.nixlore.dev>
In-Reply-To: <296321.patch.25af398f885b@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.patch.25af398f885b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527397371
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix
> @@ -1,114 +1,140 @@
> [...]
> +      touch "$out/include/CFOpenDirectory/CFOpenDirectoryConstantsPriv.h"
> +      install -t "$out/include/OpenDirectory" \
> +        Framework/OpenDirectoryPriv.h \
> +        Framework/NSOpenDirectoryPriv.h
> +    '';
> +  });
> +
> +  libmallocPrivate = stdenvNoCC.mkDerivation {

can all of  these trivial copy builders be 
```
libmallocPrivate = runcommandCC "libmalloc-private" {} ''
 mkdir -p $out/include
  cp ${libmalloc.src}/private/*.h $out/include
''
```
?
