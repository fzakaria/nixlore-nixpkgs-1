From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyoxigraph: init at 0.4.5
Date: Sat, 28 Dec 2024 22:53:50 +0000
Message-ID: <368568.rc1899029575@nixpkgs.nixlore.dev>
In-Reply-To: <368568.rc1899023453@nixpkgs.nixlore.dev>
References: <368568@nixpkgs.nixlore.dev> <368568.rc1899023453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368568#discussion_r1899029575
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12241,6 +12241,10 @@ self: super: with self; {
>  
>    pyowm = callPackage ../development/python-modules/pyowm { };
>  
> +  pyoxigraph = callPackage ../development/python-modules/pyoxigraph {
> +    inherit (darwin.apple_sdk.frameworks) IOKit Security;

With this change I was able to build the following packages on aarch64-darwin:
- python39Packages.pyoxigraph
- python310Packages.pyoxigraph
- python311Packages.pyoxigraph
- python312Packages.pyoxigraph
- python313Packages.pyoxigraph
