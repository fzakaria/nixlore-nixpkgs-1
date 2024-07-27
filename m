From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kakounePlugins.hop-kak: init at 0.2.0
Date: Sat, 27 Jul 2024 05:10:38 +0000
Message-ID: <328538.rc1693830883@nixpkgs.nixlore.dev>
In-Reply-To: <328538.patch.1d4821cd659b@nixpkgs.nixlore.dev>
References: <328538@nixpkgs.nixlore.dev> <328538.patch.1d4821cd659b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328538#discussion_r1693830883
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -131,6 +132,41 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
> [...]
>  
> +  hop-kak = rustPlatform.buildRustPackage rec {
> +    pname = "hop-kak";
> +    version = "0.2.0";
> +
> +    src = fetchgit {
> +      url = "https://git.sr.ht/~hadronized/hop.kak";
> +      rev = "7314ec64809a69e0044ba7ec57a18b43e3b5f005";

Appears to be no tags in the upstream repository. Sad! Normally there is a `"v${version}"` here that relates to a tag in the repository, which powers @r-ryantm to automatically update this thing.
