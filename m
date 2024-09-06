From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Fri, 06 Sep 2024 12:27:40 +0000
Message-ID: <340073.rc1747041813@nixpkgs.nixlore.dev>
In-Reply-To: <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev> <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#discussion_r1747041813
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -94,6 +95,12 @@ stdenv.mkDerivation rec {
>         $out/libexec/netdata/plugins.d/slabinfo.plugin.org
>      mv $out/libexec/netdata/plugins.d/debugfs.plugin \
>         $out/libexec/netdata/plugins.d/debugfs.plugin.org
> +    ${lib.optionalString withNdsudo ''
> +      mv $out/libexec/netdata/plugins.d/ndsudo \
> +         $out/libexec/netdata/plugins.d/ndsudo.org
> +
> +      ln -s /run/netdata/ndsudo/ndsudo $out/libexec/netdata/plugins.d/ndsudo

Because most plugins use[ hardcoded path to `ndsudo`](https://github.com/search?q=repo%3Anetdata%2Fnetdata+%22ndsudoPath+%3A%3D%22&type=code) I think it's easier to have a "stub" `ndsudo` in the package itself instead of trying to patch those plugins to use other location. 
What do you think?
