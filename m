From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Sun, 02 Jun 2024 20:24:04 +0000
Message-ID: <293032.rc1623647040@nixpkgs.nixlore.dev>
In-Reply-To: <293032.rc1511823535@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev> <293032.rc1511823535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#discussion_r1623647040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
> @@ -1,29 +1,45 @@
> [...]
> +, swift
> +, swiftpm
> +, swiftpm2nix
> +, darwin
> +}:
> +
> +let
> +  generated = swiftpm2nix.helpers ./generated;

I don't know, you probably should do some research in the open PRs to see if you can find something already
