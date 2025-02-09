From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wcslib: refactor and fix noBrokenSymlinks
Date: Sun, 09 Feb 2025 14:13:24 +0000
Message-ID: <380492.rc1948115999@nixpkgs.nixlore.dev>
In-Reply-To: <380492.patch.914f4e549a2a@nixpkgs.nixlore.dev>
References: <380492@nixpkgs.nixlore.dev> <380492.patch.914f4e549a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380492#discussion_r1948115999
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcslib/package.nix b/pkgs/by-name/wc/wcslib/package.nix
> @@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
>      "man"
>    ];
>  
> +  postInstall = ''
> +    rm $out/share/doc/wcslib/wcslib

I know this fixes the build, but nuking paths without any apparent connection to the underlying issue gives me a bad feeling. We have no way of detecting when this workaround can be removed again.
