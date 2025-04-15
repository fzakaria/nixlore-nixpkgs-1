From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Tue, 15 Apr 2025 10:13:50 +0000
Message-ID: <398813.rc2044180452@nixpkgs.nixlore.dev>
In-Reply-To: <398813.rc2044119080@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.rc2044119080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2044180452
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  jemalloc,
> +  sqlite,
> +  vulkan-loader,
> +  wayland,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "geph5";
> +  version = "0.2.43"; # 0.2.44 and above needs rust 2024.

> The release mode is such:
> 
> 1. new content is getting added to `master` and/or `staging` (idk in which order exactly).
> 2. those are getting tested and move to `nixpkgs-unstable` and then `nixos-unstable`.
> 3. in late May and November a new stable branch emerges from `nixos-unstable`
> 4. optionally (by request or by security-wise necessity) some content can be backported to the current stable branch
> 
> You can backport it to 24.11 in a separate PR, but idk whether (and how) you can init there with an older version.

Thank you very much for the explanation, I'll try submitting to 24.11. after this PR passes.
