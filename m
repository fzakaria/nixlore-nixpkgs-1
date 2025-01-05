From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg24: add freepg patches
Date: Sun, 05 Jan 2025 17:52:59 +0000
Message-ID: <368275.rc1903314415@nixpkgs.nixlore.dev>
In-Reply-To: <368275.patch.0d7cdd823a3e@nixpkgs.nixlore.dev>
References: <368275@nixpkgs.nixlore.dev> <368275.patch.0d7cdd823a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368275#discussion_r1903314415
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -68,15 +69,30 @@ stdenv.mkDerivation rec {
> [...]
> +      "0003-gpg-allow-import-of-previously-known-keys-even-witho.patch"
> +      "0004-tests-add-test-cases-for-import-without-uid.patch"
> +      "0005-gpg-drop-import-clean-from-default-keyserver-import-.patch"
> +      "0006-Do-not-use-OCB-mode-even-if-AEAD-OCB-key-preference-.patch"
> +      "0007-Revert-the-introduction-of-the-RFC4880bis-draft-into.patch"
> +      "0008-avoid-systemd-deprecation-warning.patch"
> +      "0009-Add-systemd-support-for-keyboxd.patch"
> +      "0010-doc-Remove-profile-and-systemd-example-files.patch"

I don’t know if globs work here, but if not perhaps we could do it manually in `postPatch` instead, to ensure that we never miss a new patch.
