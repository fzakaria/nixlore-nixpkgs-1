From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: init at 1.48.7
Date: Wed, 14 May 2025 11:35:04 +0000
Message-ID: <360002.rc2088728586@nixpkgs.nixlore.dev>
In-Reply-To: <360002.patch.fb45fb279970@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev> <360002.patch.fb45fb279970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002#discussion_r2088728586
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchurl {
> +    url = "https://capacities-desktop-app.fra1.cdn.digitaloceanspaces.com/Capacities-1.43.34.AppImage";
> +    sha256 = "sha256-2XQOog60plA8yJX/y+89Us0fTGB2BPiKnLyCS2AjrXI=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit name src; };
> +in
> +appimageTools.wrapType2 rec {

I dont think this need to be `rec`, since `name` is available in the parent scope
