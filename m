From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small flatpak fixes
Date: Wed, 12 Feb 2025 20:03:18 +0000
Message-ID: <381532.rc1953321743@nixpkgs.nixlore.dev>
In-Reply-To: <381532.patch.ebe558a572c4@nixpkgs.nixlore.dev>
References: <381532@nixpkgs.nixlore.dev> <381532.patch.ebe558a572c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381532#discussion_r1953321743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -74,10 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
>        "out"
>        "dev"
>      ]
> -    ++ lib.optionals (withDocbookDocs || withGtkDoc) [
> -      "devdoc"
> +    ++ lib.optionals withDocbookDocs [

One small thing: I don't like how the first commit combines those two outputs under one option and the next one moves devdoc under another condition. Would probably be better to do this in one.
