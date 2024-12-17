From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hanko: init at 0.5.2
Date: Tue, 17 Dec 2024 21:50:30 +0000
Message-ID: <366005.rc1889272477@nixpkgs.nixlore.dev>
In-Reply-To: <366005.patch.792b24aafeae@nixpkgs.nixlore.dev>
References: <366005@nixpkgs.nixlore.dev> <366005.patch.792b24aafeae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366005#discussion_r1889272477
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "hanko";
> +  version = "0.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "SRv6d";
> +    repo = pname;

`repo = pname;` is an antipattern as the repo name isn't inherently related to the pname in any way
```suggestion
    repo = "hanko";
```
