From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 21 Oct 2023 12:03:15 +0000
Message-ID: <262506.rc1367718740@nixpkgs.nixlore.dev>
In-Reply-To: <262506.patch.5ab4b6890d56@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev> <262506.patch.5ab4b6890d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#discussion_r1367718740
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -239,7 +242,7 @@ in runCommandLocal name {
>    };
>  } ''
>    mkdir -p $out/bin
> -  ln -s ${bin} $out/bin/${pname}
> +  ln -s ${bin} $out/bin/${name}

> Since `buildFHSEnvBubblewrap` would also link its output to `ln -s ${bin} $out/bin/${pname}` and some packages relied on this behavior, we change this line to `ln -s ${bin} $out/bin/${name}` so that existing packages are not broken.

But what if an existing package uses `pname` (without version) and relies on it? Is there any package that relies on this?
