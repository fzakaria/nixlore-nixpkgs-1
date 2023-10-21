From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 21 Oct 2023 14:21:33 +0000
Message-ID: <262506.rc1367737619@nixpkgs.nixlore.dev>
In-Reply-To: <262506.rc1367718740@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev> <262506.rc1367718740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#discussion_r1367737619
X-GitHub-Login: hexclover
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

The link destination has always been `$out/bin/${CORRECT_PNAME-CORRECT_VERSION}`. Before https://github.com/NixOS/nixpkgs/commit/055b69b76dc66c24d7b948b2c913eaf438194fbd, `buildFHSEnvBubblewrap` should have returned derivations without a `pname`, only `name`, so packages should not be able to rely on that attribute. Besides, I think it's just easier for packages to just use what they passed as `pname` to `buildFHSEnv` instead of looking at the return value.

But maybe a better way to test is to just test to rebuild all affected packages.
