From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: init at 0.8.62
Date: Sun, 29 Sep 2024 08:44:09 +0000
Message-ID: <344492.rc1779987859@nixpkgs.nixlore.dev>
In-Reply-To: <344492.patch.4ba3432c65c7@nixpkgs.nixlore.dev>
References: <344492@nixpkgs.nixlore.dev> <344492.patch.4ba3432c65c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344492#discussion_r1779987859
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +in
> +flutter322.buildFlutterApplication {
> +  inherit pname version src;
> +
> +  postPatch = ''
> +    sed -i 's|DynamicLibrary.open("libclash.so")|DynamicLibrary.open("${libclash}/libclash.so")|' \
> +      lib/clash/core.dart
> +  '';

```suggestion
  patchPhase = ''
    runHook prePatch
    sed -i 's|DynamicLibrary.open("libclash.so")|DynamicLibrary.open("${libclash}/libclash.so")|' \
      lib/clash/core.dart
  runHook postPatch
  '';
```
