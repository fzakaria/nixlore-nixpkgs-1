From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huion-switcher: init at 0.5.0
Date: Sun, 13 Apr 2025 04:06:29 +0000
Message-ID: <397629.rc2040886976@nixpkgs.nixlore.dev>
In-Reply-To: <397629.rc2040742395@nixpkgs.nixlore.dev>
References: <397629@nixpkgs.nixlore.dev> <397629.rc2040742395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397629#discussion_r2040886976
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huion-switcher/package.nix b/pkgs/by-name/hu/huion-switcher/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "huion-switcher";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "whot";
> +    repo = pname;
> +    tag = version;

#310373 is still an active discussion and using rec will also silently break when overridden in an arguably worse way.
