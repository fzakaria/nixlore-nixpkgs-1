From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.6 -> 0.3.11
Date: Fri, 21 Feb 2025 09:09:06 +0000
Message-ID: <383546.c2673990626@nixpkgs.nixlore.dev>
In-Reply-To: <383546@nixpkgs.nixlore.dev>
References: <383546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383546#issuecomment-2673990626
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed this using `nix run nixpkgs#nixpkgs-review -- pr 383546` and I'm happy to report it works well on my 6900XT, including 0.3.10's speculative decoding features (accessible from the beaker/lab icon after loading main model; near top right).

A couple of minor things I noticed, not specific to this PR:
1. `lms` command line interface is present in the AppImage (`resources/app/.webpack/lms`), but not present in the nix output... that **maybe** that's an easy add by duplicating:
https://github.com/NixOS/nixpkgs/blob/f7dafd65c6e75dc30b97550c9bb695cac85e79bc/pkgs/by-name/lm/lmstudio/linux.nix#L30
and changing it to something like:
    ```nix
    install -D ${appimageContents}/resources/app/.webpack/lms -t $out/bin
    ```
    though I'm not certain of that
2. The main binary is actually `lm-studio` within the AppImage rather than `lmstudio`
