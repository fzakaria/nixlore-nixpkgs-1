From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Wed, 13 Mar 2024 22:08:07 +0000
Message-ID: <295447.rc1523970714@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1523968168@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1523968168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1523970714
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -1,52 +1,48 @@
> [...]
> +        $out/usr/lib/${pname}/resources/app/.webpack/main/index.js \
>          --replace \
>            'checkUdev=()=>{try{if(c.default.existsSync(f))return c.default.readFileSync(f,"utf-8").trim()===l.trim()}catch(e){console.error(e)}return!1}' \
>            'checkUdev=()=>{return 1}'
>      '';
>    };
> +in appimageTools.wrapType2 {
> +  inherit pname version src;

BTW: [`nix-diff`](https://github.com/Gabriella439/nix-diff) is a great tool to find changes like this.
