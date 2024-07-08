From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Mon, 08 Jul 2024 15:34:10 +0000
Message-ID: <325562.rc1668866301@nixpkgs.nixlore.dev>
In-Reply-To: <325562.rc1668848669@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev> <325562.rc1668848669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#discussion_r1668866301
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -1,39 +1,158 @@
> [...]
> +  # Can't avoid the double wrapping, the binary wrapper from qtWrapperArgs doesn't support --run
> +  postFixup = ''
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/pcsx2-qt \
> +      --run 'if [[ -z $I_WANT_A_BROKEN_WAYLAND_UI ]]; then export QT_QPA_PLATFORM=xcb; fi'
> +  '';
> +
> +  meta = {

I forgot this. Thanks, I will retake this when the other PR is merged.
