From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-all-reason: init at 1.2988.0
Date: Tue, 15 Apr 2025 03:31:25 +0000
Message-ID: <398686.rc2043479900@nixpkgs.nixlore.dev>
In-Reply-To: <398686.patch.1fab1498a5a4@nixpkgs.nixlore.dev>
References: <398686@nixpkgs.nixlore.dev> <398686.patch.1fab1498a5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398686#discussion_r2043479900
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/download/v${version}/Beyond-All-Reason-${version}.AppImage";
> +    hash = "sha256-ZJW5BdxxqyrM2TJTO0SBp4BXt3ILyi77EZx73X8hqJE=";
> +  };
> +  appimageContents = appimageTools.extractType1 { inherit name src; };
> +in
> +appimageTools.wrapType2 rec {

this rec is unnecessary
```suggestion
appimageTools.wrapType2 {
```
