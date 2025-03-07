From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {buildNpmPackage,node-gyp}: fix cross builds
Date: Fri, 07 Mar 2025 01:39:15 +0000
Message-ID: <387729.rc1984276261@nixpkgs.nixlore.dev>
In-Reply-To: <387729.rc1984176230@nixpkgs.nixlore.dev>
References: <387729@nixpkgs.nixlore.dev> <387729.rc1984176230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387729#discussion_r1984276261
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-gyp/package.nix b/pkgs/by-name/no/node-gyp/package.nix
> @@ -20,6 +21,7 @@
>  
>    postPatch = ''
>      ln -s ${./package-lock.json} package-lock.json
> +    sed -E -i -e 's/sys.platform/"${stdenv.targetPlatform.parsed.kernel.name}"/g' gyp/pylib/gyp/**.py

We definitely can. Pushed!
