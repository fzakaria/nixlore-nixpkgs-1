From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cope: remove
Date: Mon, 15 Apr 2024 02:50:20 +0000
Message-ID: <303596.c2054535546@nixpkgs.nixlore.dev>
In-Reply-To: <303596@nixpkgs.nixlore.dev>
References: <303596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303596#issuecomment-2054535546
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cope actually still works pretty well if it's patched for the warnings, I was running the warnings patch plus my own to make it use nixos's command-not-found.

![image](https://github.com/NixOS/nixpkgs/assets/4991612/9723e3d5-31c3-4467-8864-81d3eac15c9a)

Applied this overlay for my version @ https://github.com/deftdawg/cope
```
nixpkgs.overlays = [
    # Fix Cope using DeftDawg Version
		(final: prev: {
			cope = prev.cope.overrideAttrs (oldAttrs: {
				version = "unstable-2024-03-27";
        src = pkgs.fetchFromGitHub {
          owner = "deftdawg";
          repo = "cope";
          rev = "ad0c1ebec5684f5ec3e8becf348414292c489175";
          sha256 = "sha256-LMAir7tUkjHtKz+KME/Raa9QHGN1g0bzr56fNxfURQY=";
        };
	});
    })
 ];
```

Bummer to see it go from the official repo, I guess I'll have to roll it into a flake.
