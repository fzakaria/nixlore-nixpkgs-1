From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: 0.10.9 -> 0.10.10
Date: Tue, 17 Dec 2024 09:06:51 +0000
Message-ID: <361641.rc1888148603@nixpkgs.nixlore.dev>
In-Reply-To: <361641.rc1887196455@nixpkgs.nixlore.dev>
References: <361641@nixpkgs.nixlore.dev> <361641.rc1887196455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361641#discussion_r1888148603
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -55,21 +53,19 @@ buildGoModule rec {
> [...]
> -          kclvm
> -          kclvm_cli
> -        ]
> -      }" \
> -      --prefix KCL_LIB_HOME : "${lib.makeLibraryPath [ kclvm ]}" \
> -      --prefix KCL_GO_DISABLE_INSTALL_ARTIFACT : false
> -  '';
> +  doCheck = !(with stdenv; isDarwin && isAarch64); # turning off tests in this case as ofBorg endlessly waits for a builder

I can merge it when this is fixed 👍
