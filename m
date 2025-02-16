From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.network: fix build on x86_64-darwin
Date: Sun, 16 Feb 2025 13:50:20 +0000
Message-ID: <346928.rc1957331659@nixpkgs.nixlore.dev>
In-Reply-To: <346928.rc1957256517@nixpkgs.nixlore.dev>
References: <346928@nixpkgs.nixlore.dev> <346928.rc1957256517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346928#discussion_r1957331659
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -300,6 +300,13 @@ self: super: ({
>      __darwinAllowLocalNetworking = true;
>    });
>  
> +  # network requires `IP_RECVTOS`, which was added in 10.15.

This is gone in 25.05 anyway as we dropped support for versions below macOS 11. It also shouldn't matter unless the package also uses 10.14+-only APIs.
