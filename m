From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak many packages
Date: Sat, 15 Feb 2025 12:16:14 +0000
Message-ID: <382295.rc1957104873@nixpkgs.nixlore.dev>
In-Reply-To: <382295.patch.2bee06ff1cf4@nixpkgs.nixlore.dev>
References: <382295@nixpkgs.nixlore.dev> <382295.patch.2bee06ff1cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382295#discussion_r1957104873
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/unbreak.nu b/maintainers/scripts/haskell/unbreak.nu
> @@ -0,0 +1,34 @@
> [...]
> +      log info $"($package) is still broken."
> +      log debug $"($package) build log:\n($res.stderr)"
> +      return true
> +    }
> +}
> +
> +def main [] {
> +    # Technically the par-each + sed -i could cause a race condition accessing that file, but it's unlikely that we get

You can avoid this problem altogether by using `flock(2)` on Linux (and `pkgs.flock` has an implementation that works on macOS apparently) to acquire / wait for an exclusive lock on `broken.yaml` in order to edit it.
