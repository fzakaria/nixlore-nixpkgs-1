From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: fix crash accessing uninitialized properties
Date: Mon, 16 Sep 2024 12:33:24 +0000
Message-ID: <342292.rc1761062140@nixpkgs.nixlore.dev>
In-Reply-To: <342292.patch.00a082f90932@nixpkgs.nixlore.dev>
References: <342292@nixpkgs.nixlore.dev> <342292.patch.00a082f90932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342292#discussion_r1761062140
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -64,6 +64,11 @@ in stdenv'.mkDerivation (finalAttrs: {
>        url = "https://github.com/musescore/MuseScore/pull/24326/commits/b274f13311ad0b2bce339634a006ba22fbd3379e.patch";
>        hash = "sha256-ZGmjRa01CBEIxJdJYQMhdg4A9yjWdlgn0pCPmENBTq0=";
>      })
> +    (fetchpatch {
> +      name = "fix-crash-accessing-uninitialized-properties.patch";
> +      url = "https://github.com/musescore/MuseScore/pull/24714.patch";

(Note: this is a stable URL because the PR was already merged: the diff will not change.)
