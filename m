From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: migrate from nodePackages
Date: Mon, 03 Feb 2025 21:55:19 +0000
Message-ID: <372221.rc1940085460@nixpkgs.nixlore.dev>
In-Reply-To: <372221.patch.f4e91ee85ca9@nixpkgs.nixlore.dev>
References: <372221@nixpkgs.nixlore.dev> <372221.patch.f4e91ee85ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372221#discussion_r1940085460
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "eas-cli";
> +  version = "14.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "expo";
> +    repo = "eas-cli";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
