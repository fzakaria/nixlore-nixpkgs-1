From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: fix aarch64-linux build
Date: Sat, 01 Feb 2025 18:46:32 +0000
Message-ID: <378593.rc1938325000@nixpkgs.nixlore.dev>
In-Reply-To: <378593.patch.d6d8d84f603b@nixpkgs.nixlore.dev>
References: <378593@nixpkgs.nixlore.dev> <378593.patch.d6d8d84f603b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378593#discussion_r1938325000
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -60,7 +60,7 @@ buildGoModule rec {
>        cacert
>        jq
>        moreutils
> -      python3
> +      python311

```suggestion
      (python3.withPackages (ps: [ distutils ]))
```
