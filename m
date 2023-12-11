From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Mon, 11 Dec 2023 10:42:17 +0000
Message-ID: <273098.rc1422281274@nixpkgs.nixlore.dev>
In-Reply-To: <273098.patch.53c6ef9577a0@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.patch.53c6ef9577a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1422281274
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

```suggestion
      rm -rf $out/share/gitkraken/resources/app.asar.unpacked/git
      ln -s ${git} $out/share/gitkraken/resources/app.asar.unpacked/git
      makeWrapper $out/share/gitkraken/gitkraken $out/bin/gitkraken --set GIT_SSL_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt"
```
using pname as much as possible where the string matches is an anti pattern
