From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Thu, 17 Apr 2025 00:41:11 +0000
Message-ID: <295447.rc2047997209@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1523968168@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1523968168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r2047997209
X-GitHub-Login: zh4ngx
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

I ran into this type of problem again packaging `beeper`, which requires `# passthru src to make nix-update work`, and it was a real head-scratcher. Because `wrapType2` calls `extract`, it makes sense to me to pass `postExtract` through.
