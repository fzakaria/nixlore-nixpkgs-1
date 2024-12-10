From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: fix fhsenv version
Date: Tue, 10 Dec 2024 23:49:22 +0000
Message-ID: <363168.rc1879090673@nixpkgs.nixlore.dev>
In-Reply-To: <363168.patch.86731c1e55c1@nixpkgs.nixlore.dev>
References: <363168@nixpkgs.nixlore.dev> <363168.patch.86731c1e55c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363168#discussion_r1879090673
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
> @@ -76,7 +76,7 @@ buildFHSEnv rec {
>        "houdini/sbin/sesinetd"
>      ];
>    in ''
> -    WRAPPER=$out/bin/${name}
> +    WRAPPER=$out/bin/${pname}

This is [`pname` misuse](https://github.com/NixOS/nixpkgs/issues/277994). Might be worth fixing it in this PR since the line is changed anyway.
