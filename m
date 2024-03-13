From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Wed, 13 Mar 2024 22:04:41 +0000
Message-ID: <295447.rc1523968168@nixpkgs.nixlore.dev>
In-Reply-To: <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.patch.8d00345f2b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1523968168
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

Due to the change to use `wrapType2`, the `postExtract` above is no longer applied to `src`. This means that when starting bazecor, we get the "Bazecor lacks write access to your Dygma keyboard" prompt on startup that this `postExtract` was supposed to avoid.

One way to fix this would be to use `wrapImage` again, eg most minimally like this:
```suggestion
in appimageTools.wrapAppImage {
  inherit pname version;
  src = appimageContents;
```
But in that case, it probably makes more sense to inline `src` above and then rename `appimageContents` to `src` again.
