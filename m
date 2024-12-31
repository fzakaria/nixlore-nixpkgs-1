From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Tue, 31 Dec 2024 13:45:06 +0000
Message-ID: <367757.rc1900120787@nixpkgs.nixlore.dev>
In-Reply-To: <367757.patch.603733851b49@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev> <367757.patch.603733851b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#discussion_r1900120787
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smokeping.nix b/nixos/modules/services/monitoring/prometheus/exporters/smokeping.nix
> @@ -13,7 +13,7 @@ let
>      name = "goDuration";
>      description = "Go duration (https://golang.org/pkg/time/#ParseDuration)";
>      check =
> -      x: types.str.check x && builtins.match "(-?[0-9]+(\.[0-9]+)?(ns|us|µs|ms|s|m|h))+" x != null;
> +      x: types.str.check x && builtins.match "(-?[0-9]+(\\.[0-9]+)?(ns|us|µs|ms|s|m|h))+" x != null;

```
nix-repl> "(-?[0-9]+(\.[0-9]+)?(ns|us|µs|ms|s|m|h))+"
"(-?[0-9]+(.[0-9]+)?(ns|us|µs|ms|s|m|h))+"

nix-repl> "(-?[0-9]+(\\.[0-9]+)?(ns|us|µs|ms|s|m|h))+"
"(-?[0-9]+(\\.[0-9]+)?(ns|us|µs|ms|s|m|h))+"
```
:+1:
