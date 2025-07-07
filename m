From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 07 Jul 2025 05:49:04 +0000
Message-ID: <262427.rc2189030770@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.257c0b3921d4@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.257c0b3921d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2189030770
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # This will replace "npm install rimraf && rimraf lib/" with "rimraf lib/".
> +  preBuild = ''
> +    cat package.json | ${jq}/bin/jq '.scripts.clean = "rimraf lib/"' > package.json.tmp
> +    mv package.json.tmp package.json
> +  '';
> +
> +  meta = {
> +    description = "Homebridge";

```suggestion
    description = "Lightweight emulator of iOS HomeKit API";
```
