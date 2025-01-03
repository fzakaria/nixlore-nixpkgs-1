From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Fri, 03 Jan 2025 05:41:43 +0000
Message-ID: <370468.rc1901483198@nixpkgs.nixlore.dev>
In-Reply-To: <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev> <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#discussion_r1901483198
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  npmDepsHash = "sha256-KwPzpw85bCBfobARIlyaX4r0rRh3SlaGE7rNlPEvD6A=";
> +  dontNpmBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,app}
> +    cp -r . $out/app/sillytavern
> +    makeWrapper ${nodejs}/bin/node $out/bin/sillytavern --add-flags $out/app/sillytavern/server.js

```suggestion
    makeWrapper ${nodejs}/bin/node $out/bin/sillytavern \
      --add-flags $out/app/sillytavern/server.js \
      --set NODE_ENV production
```
It's better to just [keep up with upstream](https://github.com/SillyTavern/SillyTavern/blob/d0e1c3287a828eff65a2c92380aaad9c38531cee/start.sh#L28) and set NODE_ENV although it's not doing much at the moment.
