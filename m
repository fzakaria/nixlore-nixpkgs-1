From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: build with go_1_20
Date: Sun, 29 Oct 2023 12:50:38 +0000
Message-ID: <263780.rc1375431673@nixpkgs.nixlore.dev>
In-Reply-To: <263780.rc1375032447@nixpkgs.nixlore.dev>
References: <263780@nixpkgs.nixlore.dev> <263780.rc1375032447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263780#discussion_r1375431673
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -1,16 +1,23 @@
> [...]
>    common = opts: callPackage (k3s_builder opts);
> +  # extraArgs is the extra arguments passed in by the caller to propogate downward.
> +  # This is to allow all-packages.nix to do:
> +  #
> +  #     let k3s_1_23 = (callPackage ./path/to/k3s {
> +  #       commonK3sArg = ....
> +  #     }).k3s_1_23;
> +  extraArgs = lib.filterAttrs (n: v: !(lib.elem n [ "callPackage" ]) ) args;

Updated, thanks!
