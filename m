From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 03:55:59 +0000
Message-ID: <264084.rc1375642898@nixpkgs.nixlore.dev>
In-Reply-To: <264084.patch.4eeff46bbb70@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev> <264084.patch.4eeff46bbb70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#discussion_r1375642898
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
>      sha256 = "add96ad3509d4d5c6d8658b005dfd046963cd6bb0a4e1f3e88f726a86c05810f";
>    };
>  
> +  passthru = {
> +    tests = { inherit (nixosTests) freetube; };

actually, i think I will remove unnecessary nesting
