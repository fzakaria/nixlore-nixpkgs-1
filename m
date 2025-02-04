From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Tue, 04 Feb 2025 19:17:55 +0000
Message-ID: <365493.rc1941764152@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1941605568@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1941605568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1941764152
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -1,81 +1,147 @@
> [...]
> +  # The initial value of `SYSTEMD_UNITDIR` is set in `cmake/FindJournald` which uses pkg-config to find the systemd
> +  # unit directory. `src/CMakeLists.txt` only sets `SYSTEMD_UNITDIR` to `/lib/systemd/system` if it's unset.
> +  #
> +  # Unfortunately, this resolves to systemd's Nix store path which is immutable. Consequently, CMake fails when trying
> +  # to install fluent-bit's systemd unit files to the systemd Nix store path.
> +  #
> +  # We fix this by replacing `${SYSTEMD_UNITDIR}` instances in `src/CMakeLists.txt`.
> +  postPatch = ''

There's some black magic attributes for setting pkg-config variables.

https://github.com/search?q=repo:NixOS/nixpkgs%20systemdsystemunitdir%20cmake%20pkg-config&type=code

In this case it's `PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR`. No idea where this is documented.
