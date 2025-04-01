From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Tue, 01 Apr 2025 22:25:23 +0000
Message-ID: <391455.rc2023755085@nixpkgs.nixlore.dev>
In-Reply-To: <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2023755085
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    substituteInPlace $out/share/applications/vpkedit.desktop \
> +      --replace-fail "/opt/vpkedit/vpkedit" "vpkedit"
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "$out"}/bin/vpkeditcli";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/vpkeditcli";
```
My bad...
