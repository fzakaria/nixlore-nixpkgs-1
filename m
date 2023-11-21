From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws2cli: fix urllib3 build
Date: Tue, 21 Nov 2023 08:31:54 +0000
Message-ID: <268590.rc1400194456@nixpkgs.nixlore.dev>
In-Reply-To: <268590.rc1399470477@nixpkgs.nixlore.dev>
References: <268590@nixpkgs.nixlore.dev> <268590.rc1399470477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268590#discussion_r1400194456
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -20,8 +20,10 @@ let
> [...]
> -        format = "setuptools";
> -        pyproject = null;
> +        pyproject = true;
> +        nativeBuildInputs = with python3.pkgs; [
> +          setuptools
> +        ];
>          src = prev.src.override {
>            version = "1.26.18";

@andrevmatos  while its more correct, this was already like this on master, since awscli is an application, can we reduce number of changes to this PR just to get this merged sooner
