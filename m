From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: add avxSupport override
Date: Tue, 04 Jun 2024 15:40:26 +0000
Message-ID: <299603.rc1626240750@nixpkgs.nixlore.dev>
In-Reply-To: <299603.patch.2e9c2a5c3c6a@nixpkgs.nixlore.dev>
References: <299603@nixpkgs.nixlore.dev> <299603.patch.2e9c2a5c3c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299603#discussion_r1626240750
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -29,6 +29,7 @@ with lib;
>  
>  { version, sha256, patches ? []
>  , license ? lib.licenses.sspl
> +, avxSupport ? true

```suggestion
, avxSupport ? stdenv.hostPlatform.avxSupport
```
