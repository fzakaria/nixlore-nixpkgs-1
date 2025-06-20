From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daed: add systemd service
Date: Fri, 20 Jun 2025 07:37:22 +0000
Message-ID: <417217.rc2158256794@nixpkgs.nixlore.dev>
In-Reply-To: <417217.patch.4b5e2c21bd89@nixpkgs.nixlore.dev>
References: <417217@nixpkgs.nixlore.dev> <417217.patch.4b5e2c21bd89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417217#discussion_r2158256794
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
> @@ -95,6 +95,12 @@ buildGoModule rec {
>      runHook postBuild
>    '';
>  
> +  postInstall = ''
> +    install -Dm444 $src/install/daed.service -t $out/lib/systemd/system
> +    substituteInPlace $out/lib/systemd/system/daed.service \
> +      --replace /usr/bin $out/bin

```suggestion
      --replace-fail /usr/bin $out/bin
```

`--replace` is deprecated
