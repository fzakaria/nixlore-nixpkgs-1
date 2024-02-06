From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tectonic: wrap with a correct --web-bundle
Date: Tue, 06 Feb 2024 08:08:17 +0000
Message-ID: <286615.rc1479363692@nixpkgs.nixlore.dev>
In-Reply-To: <286615.patch.771e06e9eedb@nixpkgs.nixlore.dev>
References: <286615@nixpkgs.nixlore.dev> <286615.patch.771e06e9eedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286615#discussion_r1479363692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -1,41 +1,43 @@
> [...]
> +let
> +
> +  # The version locked tectonic web bundle, redirected from:
> +  #   https://relay.fullyjustified.net/default_bundle_v33.tar
> +  # To check for updates, see:
> +  #   https://github.com/tectonic-typesetting/tectonic/blob/master/crates/bundles/src/lib.rs
> +  # ... and look up `get_fallback_bundle_url`.
> +  TECTONIC_WEB_BUNDLE_LOCKED = "https://data1.fullyjustified.net/tlextras-2022.0r0.tar";

Great comment, though perhaps it's not needed to put this in a `let in` block, and can be written straight in `passthru`.
