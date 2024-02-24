From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: support local icons
Date: Sat, 24 Feb 2024 19:56:41 +0000
Message-ID: <291208.rc1501689595@nixpkgs.nixlore.dev>
In-Reply-To: <291208.patch.309e8bc547ff@nixpkgs.nixlore.dev>
References: <291208@nixpkgs.nixlore.dev> <291208.patch.309e8bc547ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291208#discussion_r1501689595
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -63,6 +78,7 @@ buildNpmPackage rec {
>        --set-default PORT 3000 \
>        --set-default HOMEPAGE_CONFIG_DIR /var/lib/homepage-dashboard
>  
> +    ${if enableLocalIcons then installLocalIcons else ""}

Style nit: there's usually a blank line before the `runHook ...`.
