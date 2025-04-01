From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop-source: 7.46.0 -> 7.48.0
Date: Tue, 01 Apr 2025 18:22:54 +0000
Message-ID: <395239.rc2023469521@nixpkgs.nixlore.dev>
In-Reply-To: <395239.patch.0bf7e46300dd@nixpkgs.nixlore.dev>
References: <395239@nixpkgs.nixlore.dev> <395239.patch.0bf7e46300dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395239#discussion_r2023469521
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/package.nix b/pkgs/by-name/si/signal-desktop-source/package.nix
> @@ -77,13 +77,42 @@ let
> [...]
>    src = fetchFromGitHub {
>      owner = "signalapp";
>      repo = "Signal-Desktop";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-pV28jcIQcPjyZL8q+gisnlfAGf0SOKDQ7OxacTM3B0M=";
> +    hash = "sha256-/jtuGsBOFsSgJZNpRilWZ0daI0iYVziZBaF/vLvQ7NU=";
> +  };
> +  stickerCreator = stdenv.mkDerivation {

Can we move this out of the main derivation into the `let ... in` block? The `finalAttrs` referring to the outer derivation is a bit confusing.
