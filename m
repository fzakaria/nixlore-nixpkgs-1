From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: fix build failure on darwin
Date: Fri, 22 Mar 2024 11:15:51 +0000
Message-ID: <297968.rc1535420891@nixpkgs.nixlore.dev>
In-Reply-To: <297968.rc1535371104@nixpkgs.nixlore.dev>
References: <297968@nixpkgs.nixlore.dev> <297968.rc1535371104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297968#discussion_r1535420891
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -56,14 +57,16 @@ buildGoModule rec {
>      dontInstall = true;
>      dontFixup = true;
>      outputHashMode = "recursive";
> -    outputHash = "sha256-QdyXSPshzugkDTJoUrJlHNuhPAyR9gae5Cbk8Q8FSl4=";
> +    outputHash = if stdenv.isLinux then "sha256-3CZgs732c6Z64t2sfWjPAmMFKVTzoolv2TwrbjeRCBA=" else "sha256-NKEajOe9uDZw0MF5leiKBIRH1CHUELRho7gyCa96BO8=";

https://github.com/NixOS/nixpkgs/pull/297968/commits/6df2921ccaa8d02505a77978a5e6f5c6cbe052b3
