From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windterm: init at 2.6.1
Date: Fri, 29 Nov 2024 08:53:08 +0000
Message-ID: <359920.rc1863166439@nixpkgs.nixlore.dev>
In-Reply-To: <359920.patch.a0a03bc535a3@nixpkgs.nixlore.dev>
References: <359920@nixpkgs.nixlore.dev> <359920.patch.a0a03bc535a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359920#discussion_r1863166439
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windterm/package.nix b/pkgs/by-name/wi/windterm/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    makeWrapper $out/WindTerm $out/bin/windterm \
> +      --prefix QT_PLUGIN_PATH : "$out/lib"
> +  '';

```suggestion
  dontWrapQtApps = true;

  preFixup = ''
    makeWrapper $out/WindTerm $out/bin/windterm \
      --prefix QT_PLUGIN_PATH : "$out/lib" \
      ${qtWrapperArgs[@]}
  '';
```
