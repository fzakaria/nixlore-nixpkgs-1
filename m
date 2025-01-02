From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: re-implement using nsenter
Date: Thu, 02 Jan 2025 11:13:20 +0000
Message-ID: <370184.rc1900771106@nixpkgs.nixlore.dev>
In-Reply-To: <370184.rc1900765361@nixpkgs.nixlore.dev>
References: <370184@nixpkgs.nixlore.dev> <370184.rc1900765361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370184#discussion_r1900771106
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breakpointHook/attach.sh b/pkgs/by-name/br/breakpointHook/attach.sh
> @@ -0,0 +1,28 @@
> +#! /usr/bin/env bash
> +
> +id="$1"
> +pid="$(pgrep -f "sleep $id" | head -n1)"
> +
> +# helper to extract variables from the build env
> +getVar(){
> +  nsenter --mount --target "$pid" /bin/sh -c "

It would be more sound if we could use environ instead of `/build/env-vars`
