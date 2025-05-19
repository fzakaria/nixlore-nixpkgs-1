From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add darwin support
Date: Mon, 19 May 2025 08:02:56 +0000
Message-ID: <402861.rc2095097774@nixpkgs.nixlore.dev>
In-Reply-To: <402861.patch.054554bad7ec@nixpkgs.nixlore.dev>
References: <402861@nixpkgs.nixlore.dev> <402861.patch.054554bad7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402861#discussion_r2095097774
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
> @@ -59,6 +59,7 @@ rustPlatform.buildRustPackage rec {
>    postPatch =
>      let
>        format = (formats.toml { }).generate "${KANIDM_BUILD_PROFILE}.toml";
> +      socket_path = if stdenv.hostPlatform.isLinux then "/run/kanidm/sock" else "/var/run/kanidm.socket";

kanidmD
