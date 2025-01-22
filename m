From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 22 Jan 2025 22:34:59 +0000
Message-ID: <265771.rc1926067354@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1925846477@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1925846477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1926067354
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,182 @@
> [...]
> +  preBuild = ''
> +    # build the JS stuff
> +    pnpm build:js
> +
> +    # build the webkit extension
> +    pushd src-tauri/extension_webkit
> +    cmake .
> +    cmake --build . --parallel

that doesnt rlly work (running phases)
since those phases end up triggeting preBuild/postBuild hooks recursively..
