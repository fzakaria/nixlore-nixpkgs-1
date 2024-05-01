From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-full: fix missing files
Date: Wed, 01 May 2024 14:49:17 +0000
Message-ID: <304018.rc1586378984@nixpkgs.nixlore.dev>
In-Reply-To: <304018.patch.a1347423d217@nixpkgs.nixlore.dev>
References: <304018@nixpkgs.nixlore.dev> <304018.patch.a1347423d217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304018#discussion_r1586378984
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/wrapper.nix b/pkgs/tools/misc/parallel/wrapper.nix
> @@ -1,10 +1,18 @@
> [...]
> -''
> +symlinkJoin {
> +  name = "parallel-full-${parallel.version}";
> +  inherit (parallel) pname version meta outputs;
> +  nativeBuildInputs = [ makeWrapper ];
> +  paths = [ parallel ];
> +  postBuild = ''
> +    ${lib.concatMapStringsSep "\n" (output: "ln -s ${parallel.${output}} \$${output}") parallel.outputs}

my only snag is that `parallel.outputs` includes `out`, which i'd like to be filtered
