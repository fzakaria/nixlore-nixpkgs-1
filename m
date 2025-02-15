From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak many packages
Date: Sat, 15 Feb 2025 13:30:55 +0000
Message-ID: <382295.rc1957118267@nixpkgs.nixlore.dev>
In-Reply-To: <382295.rc1957104873@nixpkgs.nixlore.dev>
References: <382295@nixpkgs.nixlore.dev> <382295.rc1957104873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382295#discussion_r1957118267
X-GitHub-Login: wolfgangwalther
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

Ah, nice. Added `flock`!
