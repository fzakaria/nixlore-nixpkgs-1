From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itstool: fix cross, fix python warnings
Date: Tue, 01 Apr 2025 12:05:08 +0000
Message-ID: <395150.rc2022722437@nixpkgs.nixlore.dev>
In-Reply-To: <395150.patch.f0a2fe518f04@nixpkgs.nixlore.dev>
References: <395150@nixpkgs.nixlore.dev> <395150.patch.f0a2fe518f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395150#discussion_r2022722437
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
> @@ -16,16 +17,17 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>  
> +  postPatch = ''
> +    # Do not let autoconf find Python, but set it directly. This fixes cross-compilation.
> +    sed -i '13d;20d' configure.ac

I'm not comfortable with deleting two lines like that. I'd rather se a patch or `substituteInPlace --replace-fail` -- something with enough context so it cannot trivially continue when it should have failed.
