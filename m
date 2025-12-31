From: "SirWrexes" <SirWrexes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Wed, 31 Dec 2025 17:18:51 +0000
Message-ID: <388679.rc2655684347@nixpkgs.nixlore.dev>
In-Reply-To: <388679.rc2136057166@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.rc2136057166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r2655684347
X-GitHub-Login: SirWrexes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +    downloadPage = "https://github.com/BrowserWorks/Waterfox";
> +    changelog = "https://github.com/BrowserWorks/Waterfox/releases/tag/${version}";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.mpl20;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [
> +      joyfulcat
> +    ];

@neoSnakex34

I personally think that flatpaks are absolutely terrible, for a number of reasons of which you mentioned a couple.

Using them on Nix just sounds like a major footgun, even if it's from an official source.
One of the greatest features of Nix is its ability to manage *any* package, even outside `nixpkgs`.
Moreover, it is not declarative/reproducible, which is generally considered bad in the community.

I don't believe it is a good solution, nevermind the fact that it doesn't fix what's stalling this PR.
Some homemade derivation based on this package is, in my humble opinion, a much more adequate alternative.
In fact, I wager there are already some available out there.

I hope that clarifies my reaction. ☺️
