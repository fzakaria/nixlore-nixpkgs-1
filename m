From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.7 -> 0.1.9
Date: Mon, 07 Jul 2025 03:30:38 +0000
Message-ID: <421992.c3043373650@nixpkgs.nixlore.dev>
In-Reply-To: <421992@nixpkgs.nixlore.dev>
References: <421992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421992#issuecomment-3043373650
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @deftdawg I have successes with using `npm-lockfile-fix` in `fetchFromGitHub.postFetch`: [limouren/dotfiles@`352cec2`/packages/gemini-cli.nix#L16](https://github.com/limouren/dotfiles/blob/352cec24447cd696b0dd862454ff9594b15463c6/packages/gemini-cli.nix#L16)
> 
> Is that reproducible though?

Not sure, it built for me X86_64 (haven't tried on Darwin): `/nix/store/f0068syjbfc51f28j0zws51ml8r872g7-gemini-cli-0.1.9`

Overlay was this, based on @limouren's fix:
```nix
  nixpkgs.overlays = [ # MARK: Overlays to Fix Packages
  (final: prev: {
    gemini-cli = prev.gemini-cli.overrideAttrs (
    finalAttrs: prevAttrs: {
      version = "0.1.9";

      src = pkgs.fetchFromGitHub {
        owner = "google-gemini";
        repo = "gemini-cli";
        tag = "v${finalAttrs.version}";
        hash = "sha256-o+AczO0SXnWeXth5gKRadeURLM4RsWvbSYRroXVIx5g=";
        postFetch = ''
          ${lib.getExe pkgs.npm-lockfile-fix} $out/package-lock.json
        '';
      };

      npmDeps = pkgs.fetchNpmDeps {
        inherit (finalAttrs) src;
        hash = "sha256-xwW0ZtpTYGirMIpSPGdkbNlVicNzsRDlgeysJKkdyHI=";
      };
    }
  );
  })
# ...
];
```
