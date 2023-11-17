From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-cache: run tests
Date: Fri, 17 Nov 2023 14:25:25 +0000
Message-ID: <268090.rc1397396922@nixpkgs.nixlore.dev>
In-Reply-To: <268090.patch.6315e26d9eb2@nixpkgs.nixlore.dev>
References: <268090@nixpkgs.nixlore.dev> <268090.patch.6315e26d9eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268090#discussion_r1397396922
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gh-actions-cache/default.nix b/pkgs/tools/misc/gh-actions-cache/default.nix
> @@ -21,8 +21,9 @@ buildGoModule rec {
>      "-w"
>    ];
>  
> -  # Tests need network
> -  doCheck = false;
> +  # Needed for tests.
> +  # https://github.com/actions/gh-actions-cache/issues/53#issuecomment-1464954495
> +  GH_TOKEN = "dummy-token-to-facilitate-rest-client";

```suggestion
  env.GH_TOKEN = "dummy-token-to-facilitate-rest-client";
```
