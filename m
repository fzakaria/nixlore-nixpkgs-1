From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Mon, 03 Jun 2024 18:55:05 +0000
Message-ID: <273012.rc1624909929@nixpkgs.nixlore.dev>
In-Reply-To: <273012.rc1624609833@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev> <273012.rc1624609833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#discussion_r1624909929
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -321,4 +327,15 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
> [...]
> +    "10.13.6" = let applePackageMapping = namePath: applePackage''
> +                      self."10.13.6" # Have packages depend on each other
> +                                     # rather than previous versions.
> +                      { Libc = "Libc/10.13.6.nix";
> +                      }."${namePath}"
> +                      or namePath;
> +                 in import ./macos-10.13.6.nix
> +                      { applePackage' = applePackageMapping; };

Force pushed with nixfmt formatting.
