From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Mon, 08 Jul 2024 15:25:10 +0000
Message-ID: <325562.rc1668848669@nixpkgs.nixlore.dev>
In-Reply-To: <325562.patch.f27707080129@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev> <325562.patch.f27707080129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#discussion_r1668848669
X-GitHub-Login: superherointj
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

> changelog = "https://github.com/PCSX2/pcsx2/releases/tag/v${finalAttrs.version}";
> downloadPage = "https://github.com/PCSX2/pcsx2";

If meta is shared between packages, you could shared it, if you wish. Or else it's duplication. (My point is to include information)
