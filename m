From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huion-switcher: init at 0.5.0
Date: Mon, 14 Apr 2025 01:32:32 +0000
Message-ID: <397629.rc2041285139@nixpkgs.nixlore.dev>
In-Reply-To: <397629.patch.3ba38446e7be@nixpkgs.nixlore.dev>
References: <397629@nixpkgs.nixlore.dev> <397629.patch.3ba38446e7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397629#discussion_r2041285139
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huion-switcher/package.nix b/pkgs/by-name/hu/huion-switcher/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    substituteInPlace "80-huion-switcher.rules" --replace-fail \
> +      "IMPORT{program}=\"huion-switcher " \
> +      "IMPORT{program}=\"$out/bin/huion-switcher "
> +
> +    install -Dm 0644 -t "$out/lib/udev/rules.d" "80-huion-switcher.rules"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion

  doInstallCheck = true;
  nativeInstallCheck = [ versionCheckHook ];
  
  passthru.updateScript = nix-update-script { };
```
