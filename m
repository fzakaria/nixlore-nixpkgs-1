From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kchat: init at 2.4.0
Date: Mon, 19 Feb 2024 18:55:11 +0000
Message-ID: <289983.rc1494933497@nixpkgs.nixlore.dev>
In-Reply-To: <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
References: <289983@nixpkgs.nixlore.dev> <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289983#discussion_r1494933497
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      cp -r ${contents}/usr/* "$out"
> +      cp "${contents}/${pname}-desktop.desktop" "$out/share/applications/"
> +      mv "$out/bin/${pname}-${version}" "$out/bin/${pname}"
> +      substituteInPlace $out/share/applications/${pname}-desktop.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
> +    '';
> +
> +  meta = with lib; {
> +    description = "Instant messaging service part of Infomaniak KSuite.";

```suggestion
    description = "Instant messaging service part of Infomaniak KSuite";
```
