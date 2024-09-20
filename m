From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: prevent propagating inputs
Date: Fri, 20 Sep 2024 09:45:14 +0000
Message-ID: <300186.rc1768313231@nixpkgs.nixlore.dev>
In-Reply-To: <300186@nixpkgs.nixlore.dev>
References: <300186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300186#discussion_r1768313231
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

can you elaborate on issue ? ( sorry if i didnt read properly ) 

`buildPythonApplication`  should not expose `propagatedBuildInputs` in `PYTHONPATH`
