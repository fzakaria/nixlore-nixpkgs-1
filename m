From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] av1an: 0.4.3 -> 0.4.4
Date: Fri, 31 Jan 2025 20:25:25 +0000
Message-ID: <370509.rc1937946422@nixpkgs.nixlore.dev>
In-Reply-To: <370509.rc1937575539@nixpkgs.nixlore.dev>
References: <370509@nixpkgs.nixlore.dev> <370509.rc1937575539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370509#discussion_r1937946422
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
> @@ -60,5 +72,7 @@ rustPlatform.buildRustPackage rec {
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ getchoo ];
>      mainProgram = "av1an";
> +    # symbol index out of range file '/private/tmp/nix-build-av1an-unwrapped-0.4.4.drv-0/rustcz0anL2/librav1e-ca440893f9248a14.rlib' for architecture x86_64
> +    broken = stdenv.hostPlatform.system == "x86_64-darwin";

> badPlatforms itself is documented here: https://nixos.org/manual/nixpkgs/unstable/#var-meta-badPlatforms.

I'm aware of where badPlatforms *is*, but I don't know where it's stated it's preferred for disabling builds on specific platforms (or why it would be). In that section of the manual for example, it's actually using a pattern; in the real world example it links to, `meta.badPlatform` and `meta.broken` [are interchangeable](https://github.com/NixOS/nixpkgs/blob/b03ac42b0734da3e7be9bf8d94433a5195734b19/pkgs/os-specific/linux/systemd/default.nix#L752)

> Which is less specific.

The only thing practically more specific in the former is the mention of the hostPlatform, but you can assume the same from the broken error message. It's not like either will tell you if it's only broken on your system either

> Initially, TristanRoss (not pinging him on purpose) promoted the use of badPlatforms over broken in the Full Time Nix podcast and explained the motivation.
Since then, most committers I know have switched to it.

I can't really say I've seen the same, but I would love to see more conversation about it. It seems their actual differences aren't all that well documented, and I'd rather it not hold up PRs like this
