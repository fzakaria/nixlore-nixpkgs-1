From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] net-news-wire: init at 6.1.4
Date: Tue, 24 Oct 2023 00:01:11 +0000
Message-ID: <262904.rc1369409279@nixpkgs.nixlore.dev>
In-Reply-To: <262904.r1693723418@nixpkgs.nixlore.dev>
References: <262904@nixpkgs.nixlore.dev> <262904.r1693723418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262904#discussion_r1369409279
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/NetNewsWire/default.nix b/pkgs/applications/networking/feedreaders/NetNewsWire/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      "https://github.com/Ranchero-Software/${pname}/releases/download/mac-${version}/${pname}${version}.zip";
> +    hash = "sha256-9RuvMklwFBi7KbR0P2HU1Mpe5t78W7CwtoxAkU5E2og=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications
> +    cp -R NetNewsWire.app $out/Applications/
> +  '';

[Remember the hooks (see checklist)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages)

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/Applications
    cp -R NetNewsWire.app $out/Applications/
    
    runHook postInstall
  '';
```
