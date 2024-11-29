From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitscope.*: fix fhsenv version
Date: Fri, 29 Nov 2024 07:49:58 +0000
Message-ID: <359960.rc1863090151@nixpkgs.nixlore.dev>
In-Reply-To: <359960.patch.463095e1f61d@nixpkgs.nixlore.dev>
References: <359960@nixpkgs.nixlore.dev> <359960.patch.463095e1f61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359960#discussion_r1863090151
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/bitscope/common.nix b/pkgs/applications/science/electronics/bitscope/common.nix
> @@ -57,6 +57,7 @@ let
>      '';
>    });
>  in buildFHSEnv {
> -  name = "${attrs.toolName}-${attrs.version}";
> +  pname = attrs.toolName;
> +  version = attrs.version;

```suggestion
  inherit (attrs) version;
```
