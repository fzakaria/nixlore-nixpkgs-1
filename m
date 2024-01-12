From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:03:26 +0000
Message-ID: <280501.rc1450879590@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450879590
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmlgui/default.nix b/pkgs/applications/audio/mmlgui/default.nix
> @@ -83,6 +83,8 @@ stdenv.mkDerivation rec {
>  
>    passthru.updateScript = unstableGitUpdater {
>      url = "https://github.com/superctr/mmlgui.git";
> +    # a 0.1 tag years ago, some YYMMDD-preview tags a few months afterwards, no more tags since
> +    hardcodeZeroVersion = true;

Tags started out fine with a nice `v1.0`, then they turned into a less-nice `YYMMDD-preview` before stopping altogether.

I would preferably have this be `1.0-unstable-YYYY-MM-DD`, but that would require teaching the updater about tags (patterns?) it should ignore, or telling it outright what version it should use. The former would need more effort to implement that and has the potential of patterns going stale without attentive maintainers, but might be worthwhile. The latter idea in comparison seems like a bad idea - more things the maintainers need to pay attention to, doesn't really follow the spirit of the guideline IMO.
