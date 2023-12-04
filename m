From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: Replace vendored Qt plugins with symlinks
Date: Mon, 04 Dec 2023 07:24:20 +0000
Message-ID: <271923.rc1413459514@nixpkgs.nixlore.dev>
In-Reply-To: <271923@nixpkgs.nixlore.dev>
References: <271923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271923#discussion_r1413459514
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -327,6 +342,17 @@ backendStdenv.mkDerivation rec {
>        wrapProgram "$out/bin/$b" \
>          --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
>      done
> +    ${lib.optionalString (lib.versionAtLeast version "11.8") ''
> +      # Check we don't have any lurking vendored qt libraries that weren't
> +      # replaced during installPhase

let's avoid putting comments in strings. they unnecessarily affect drv hashes
