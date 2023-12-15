From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Fri, 15 Dec 2023 00:30:18 +0000
Message-ID: <273098.rc1427433254@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1422281274@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1422281274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1427433254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -127,10 +127,20 @@ let
> [...]
> +      mv nodegit-ubuntu-18.node nodegit-ubuntu-18-ssl-1.1.1.node
> +      mv nodegit-ubuntu-18-ssl-static.node nodegit-ubuntu-18.node
> +      chmod 755 nodegit-ubuntu-18.node
> +      popd
> +
> +      rm -rf $out/share/${pname}/resources/app.asar.unpacked/git
> +      ln -s ${git} $out/share/${pname}/resources/app.asar.unpacked/git
> +      makeWrapper $out/share/${pname}/${pname} $out/bin/${pname} --set GIT_SSL_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt"

> Since the `cp` command uses `pname`, shouldn’t we stick to this pattern for paths that reference the `$out/share/${pname}` directory?

Using pname in many places where it is not logically linked and just by coincidence the same string, is bad practice. pname could also be gitkrane-something and then things would break.

> Regarding the PR title, would something like `gitkraken: patch bundled git` be more explicit about what this PR does?

We are not really patching the binary itself either but replace it with the git from nixpkgs, so we basically devendor it.
