From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 22:50:05 +0000
Message-ID: <374647.rc1958834837@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958745337@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958745337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958834837
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-gateway/package.nix b/pkgs/by-name/fi/firezone-gateway/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-5L8jhT4qoF6gkSW0TD+fe114Kl/BZvVaFA5UoqQWudc=";
> +  sourceRoot = "${src.name}/rust";
> +  buildAndTestSubdir = "gateway";
> +
> +  # Required to remove profiling arguments which conflict with this builder

I honestly don't know why it conflicts, but the `buildRustPackage` doesn't like it. Since this is a release build we won't have the full debug information in the binary anyway, so not adding framepointers doesn't make a huge difference. I'll add them back when I figure out why it conflicts.
