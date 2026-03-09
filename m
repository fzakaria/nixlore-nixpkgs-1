From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Mon, 09 Mar 2026 12:16:54 +0000
Message-ID: <264799.rc2905070326@nixpkgs.nixlore.dev>
In-Reply-To: <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r2905070326
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bellepoule/package.nix b/pkgs/by-name/be/bellepoule/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    substituteInPlace ./sources/common/network/web_server.cpp --replace-fail "php7.4" "${php}/bin/php"
> +    substituteInPlace ./build/BellePoule/debian/bellepoule.desktop.template --replace-fail "/usr" "$out"
> +    substituteInPlace ./build/BellePoule/Makefile \
> +      --replace-fail "git" "#git" \
> +      --replace-fail "dch" "echo Ignoring: dch" \
> +      --replace-fail "/usr" ""
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace ./sources/common/network/web_server.cpp --replace-fail "php7.4" "${php}/bin/php"
    substituteInPlace ./build/BellePoule/debian/bellepoule.desktop.template --replace-fail "/usr" "$out"
    substituteInPlace ./build/BellePoule/Makefile \
      --replace-fail "git" "#git" \
      --replace-fail "dch" "echo Ignoring: dch" \
      --replace-fail "/usr" ""
  '';
```
The `patchPhase` should never be overriden, otherwise the `patches` attribute will no longer work. Package LGTM otherwise.
