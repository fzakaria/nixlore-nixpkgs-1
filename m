From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws2cli: fix urllib3 build
Date: Tue, 21 Nov 2023 08:30:35 +0000
Message-ID: <268590.rc1400192955@nixpkgs.nixlore.dev>
In-Reply-To: <268590.patch.50de31f869fc@nixpkgs.nixlore.dev>
References: <268590@nixpkgs.nixlore.dev> <268590.patch.50de31f869fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268590#discussion_r1400192955
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -20,7 +20,10 @@ let
>          };
>        });
>        urllib3 = prev.urllib3.overridePythonAttrs (prev: {
> -        format = "setuptools";
> +        pyproject = true;

awscli2 builds without this line
