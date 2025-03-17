From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Mar 2025 19:10:50 +0000
Message-ID: <374647.rc1999452237@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1999065204@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1999065204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1999452237
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3301,6 +3301,18 @@ with pkgs;
>  
>    fastlane = callPackage ../tools/admin/fastlane { };
>  
> +  firezone-server-api = callPackage ../by-name/fi/firezone-server/package.nix {
> +    mixReleaseName = "api";
> +  };

I tried to achieve this in by-name only, but wasn't sure how I can force hydra to build all three of these without adding them to all-packages. What would I have to do to achieve that? I previously tried to import `../firezone-server/generic.nix` in `firezone-server-api/package.nix` and the others, but apparently this is not something one should do (according to the CI)
