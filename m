From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Tue, 05 Nov 2024 20:34:02 +0000
Message-ID: <350552.rc1829967725@nixpkgs.nixlore.dev>
In-Reply-To: <350552.r2416636660@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev> <350552.r2416636660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#discussion_r1829967725
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    asar pack resources/ $out/share/${pname}/resources/app.asar
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \

```suggestion
    makeWrapper ${electron}/bin/electron $out/bin/${meta.mainProgram} \
```
