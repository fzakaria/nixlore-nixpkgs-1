From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: prevent propagating inputs
Date: Mon, 23 Sep 2024 22:08:38 +0000
Message-ID: <300186.rc1772287899@nixpkgs.nixlore.dev>
In-Reply-To: <300186.rc1768313231@nixpkgs.nixlore.dev>
References: <300186@nixpkgs.nixlore.dev> <300186.rc1768313231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300186#discussion_r1772287899
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -128,6 +128,12 @@ with py.pkgs; buildPythonApplication rec {
>      export HOME=$(mktemp -d)
>    '';
>  
> +  # Propagating dependencies leaks them through $PYTHONPATH which causes issues

Unfortunately it seems to be doing that
