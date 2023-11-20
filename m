From: "vtumuluri" <vtumuluri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws2cli: fix urllib3 build
Date: Mon, 20 Nov 2023 15:17:06 +0000
Message-ID: <268590.rc1399354372@nixpkgs.nixlore.dev>
In-Reply-To: <268590.rc1399305303@nixpkgs.nixlore.dev>
References: <268590@nixpkgs.nixlore.dev> <268590.rc1399305303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268590#discussion_r1399354372
X-GitHub-Login: vtumuluri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -21,6 +21,7 @@ let
>        });
>        urllib3 = prev.urllib3.overridePythonAttrs (prev: {
>          format = "setuptools";
> +        pyproject = null;

I fixed it locally using the below but like the above comment from @WolfangAukang better.
```
        # format = "setuptools";
        pyproject = true;
        nativeBuildInputs = [
          final.setuptools
        ];
```
