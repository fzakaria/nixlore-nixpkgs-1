From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sun, 03 Nov 2024 12:22:59 +0000
Message-ID: <330457.rc1826970203@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1826970203
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
> @@ -79,4 +79,61 @@
> [...]
> +    rev = "8888e4ca6b44bb7476139be4644e739035441b35";
> +    sha256 = "sha256-mC18zGHAh/u9zcYMoYjgrQfsOtjp0UwfP4JXGZWzJHs=";
> +    verifyCommit = true;
> +    publicKeys = [{
> +        type="gpg";
> +        key= fetchurl {
> +          url = "https://keys.openpgp.org/vks/v1/by-fingerprint/5EF3A41171BB77E6110ED2D01F3D03348DB1A3E2";
> +          sha256 = "sha256-xvBWfaS1py7vyDIIYGtATqBOnWafd3B6OB2Blhfm4MU=";

I think the contents of this URL will change if the key owner edits the key in any way (e.g. modifies expiry dates or adds a subkey) and then uploads their new key. We could use archive.org to keep an immutable version of this key but maybe there is a better solution.
