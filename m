From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.speechrecognition: add optional dependencies and devendor dependencies
Date: Sat, 17 Aug 2024 15:50:16 +0000
Message-ID: <334707.rc1720795217@nixpkgs.nixlore.dev>
In-Reply-To: <334707.rc1720775329@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev> <334707.rc1720775329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707#discussion_r1720795217
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pocketsphinx/default.nix b/pkgs/development/python-modules/pocketsphinx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  buildInputs = [ pocketsphinx ];
> +
> +  build-system = [
> +    cmake
> +    cython
> +    ninja
> +    pathspec

Build fails when `pathspec` is not included.

```log
> * Getting build dependencies for wheel...
>
> ERROR Missing dependencies:
>        scikit-build-core
>      pathspec>=0.10.1
```
