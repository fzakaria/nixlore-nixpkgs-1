From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:22:19 +0000
Message-ID: <280501.rc1450892848@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450892848
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
> @@ -89,6 +89,8 @@ stdenv.mkDerivation rec {
>      prettyName = "open-watcom-v2";
>      updateScript = unstableGitUpdater {
>        url = "https://github.com/open-watcom/open-watcom-v2.git";
> +      # no numerical releases, monthly "YYYY-MM-DD-Build" tags and daily "Current-build", "Last-CI-build" & "Coverity-scan" retagging

Similar to `nix-search-cli` in terms of numeric tags, but the 3 latest ones are always numberless tags that get continuously recycled by CI. No real information one can extract from that system, so I think `0` is perfectly adequate here.
