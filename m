From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Mon, 04 Dec 2023 21:23:32 +0000
Message-ID: <272029.rc1414516190@nixpkgs.nixlore.dev>
In-Reply-To: <272029.patch.5fca7feab9b1@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev> <272029.patch.5fca7feab9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#discussion_r1414516190
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -458,6 +460,8 @@ in {
>  
>      facetimehd = callPackage ../os-specific/linux/facetimehd { };
>  
> +    rust-out-of-tree-module = if lib.versionAtLeast kernel.version "6.5" then callPackage ../os-specific/linux/rust-out-of-tree-module { } else null;

6.5 => 6.6 per the rest of the PR?
