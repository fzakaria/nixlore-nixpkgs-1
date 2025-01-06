From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2cdn: init at 0.1.0 and add to pkgs.formats
Date: Mon, 06 Jan 2025 10:37:37 +0000
Message-ID: <357556.rc1903988930@nixpkgs.nixlore.dev>
In-Reply-To: <357556.patch.141f581d6f64@nixpkgs.nixlore.dev>
References: <357556@nixpkgs.nixlore.dev> <357556.patch.141f581d6f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357556#discussion_r1903988930
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2cdn/package.nix b/pkgs/by-name/js/json2cdn/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    install -Dm644 build/libs/json2cdn-${finalAttrs.version}-all.jar $out/lib/json2cdn.jar
> +
> +    makeWrapper ${lib.getExe jre_headless} $out/bin/json2cdn --add-flags "-jar $out/lib/json2cdn.jar"
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru = {
    tests.formats-cdn = tests.pkgs-lib.formats.passthru.entries.pass-cdnAtoms;
  };

```
It'd be best to add this as a package test (or alternatively, `tests.pkgs-lib`. Up to you)
