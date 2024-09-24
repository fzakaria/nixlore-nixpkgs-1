From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: prevent propagating inputs
Date: Tue, 24 Sep 2024 11:26:21 +0000
Message-ID: <300186.rc1773155356@nixpkgs.nixlore.dev>
In-Reply-To: <300186.rc1768313231@nixpkgs.nixlore.dev>
References: <300186@nixpkgs.nixlore.dev> <300186.rc1768313231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300186#discussion_r1773155356
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -128,6 +128,12 @@ with py.pkgs; buildPythonApplication rec {
>      export HOME=$(mktemp -d)
>    '';
>  
> +  # Propagating dependencies leaks them through $PYTHONPATH which causes issues

@NilsIrl can you provide an example derivation ? 

cc @natsukium @mweinelt
