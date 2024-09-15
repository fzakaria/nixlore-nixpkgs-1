From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 07:49:21 +0000
Message-ID: <341980.rc1759987919@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1759981982@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1759981982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1759987919
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -38,12 +38,11 @@ let
>    trezor-common = fetchFromGitHub {
>      owner = "trezor";
>      repo = "trezor-common";
> -    rev = "bc28c316d05bf1e9ebfe3d7df1ab25831d98d168";
> -    hash = "sha256-F1Hf1WwHqXMd/5OWrdkpomszACTozDuC7DQXW3p6248=";
> +    rev = "3a631b730bb6f91c27d41360b9b4ec063352593b";

> I don't know what submodule commits the v0.18.3.4 release used. How can you tell?

The tagged versions are pinned at this [commit](https://github.com/trezor/trezor-common/tree/bff7fdfe436c727982cc553bdfb29a9021b423b0), which is much older.

> monero-cli was failing to build on my Mac M1 with the original commit, but it builds with this one.

Ok, then it makes sense to update it.

> can you please tell me how I can identify that?

From github you can switch the current view to a tag using the the button just below the repository name. Then navigate into the `external/` directory and you will see the commits of these submodules.
