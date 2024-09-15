From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 07:30:18 +0000
Message-ID: <341980.rc1759984541@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1759981982@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1759981982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1759984541
X-GitHub-Login: philipmw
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

Thanks for the comment.

I don't know what submodule commits the `v0.18.3.4` release used. How can you tell?

Since I did not find a way to lock submodules to a specific revision, I assumed that whatever commit of the submodule is latest at the time of *monero-cli* release is the one being used.

That said, I am not sure actually how I ended up on `3a63`, since that one was probably not the latest at the time of the v0.18.3.4 release. Still, it is over a year newer than the original commit. It's dated May 24th 2024, while the original commit is over a year older than that, March 6th 2023.

*monero-cli* was failing to build on my Mac M1 with the original commit, but it builds with this one.

If the v0.18.3.4 release used the original commit of this submodule, can you please tell me how I can identify that?
