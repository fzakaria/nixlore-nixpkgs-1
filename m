From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] advantagescope: init at 3.2.0
Date: Thu, 14 Nov 2024 17:44:27 +0000
Message-ID: <294440.rc1842651627@nixpkgs.nixlore.dev>
In-Reply-To: <294440.patch.7703fcfa5fb3@nixpkgs.nixlore.dev>
References: <294440@nixpkgs.nixlore.dev> <294440.patch.7703fcfa5fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294440#discussion_r1842651627
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/advantagescope/package.nix b/pkgs/by-name/ad/advantagescope/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    aarch64-linux = fetchurl {
> +      url = "https://github.com/Mechanical-Advantage/AdvantageScope/releases/download/v${version}/advantagescope-linux-arm64-v${version}.AppImage";
> +      hash = "sha256-FAhJr8PFDhkR03WWT/FvIAJhrnR2tcBWCv8NqrPL7oM=";
> +    };
> +  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}

```suggestion
```
