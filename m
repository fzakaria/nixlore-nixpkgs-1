From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gauge: add plugin support
Date: Mon, 15 Apr 2024 16:09:02 +0000
Message-ID: <295283.rc1566039873@nixpkgs.nixlore.dev>
In-Reply-To: <295283.patch.e566c234ba41@nixpkgs.nixlore.dev>
References: <295283@nixpkgs.nixlore.dev> <295283.patch.e566c234ba41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295283#discussion_r1566039873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/wrapper.nix b/pkgs/development/tools/gauge/wrapper.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "gauge-wrapped";
> +  inherit (gauge-unwrapped) version;
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out{bin,/share/gauge/{plugins,config}}
> +    export GAUGE_HOME="$out/share/gauge"

If we need to remove logs afterwards, maybe it is easier to only copy over, what we do need?
