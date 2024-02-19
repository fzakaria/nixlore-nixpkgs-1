From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2024-01-29 -> 0.20.1-unstable-2024-02-18, cleanup
Date: Mon, 19 Feb 2024 20:14:42 +0000
Message-ID: <289943.rc1494982626@nixpkgs.nixlore.dev>
In-Reply-To: <289943.rc1494937386@nixpkgs.nixlore.dev>
References: <289943@nixpkgs.nixlore.dev> <289943.rc1494937386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289943#discussion_r1494982626
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
> @@ -102,15 +91,16 @@ crystal.buildCrystalPackage rec {
> [...]
> +    export INVIDIOUS_CONFIG="$(cat <<EOF
>      database_url: sqlite3:///dev/null
>      hmac_key: "this-is-required"
>      EOF
> -    )" $out/bin/invidious --help
> +    )"
> +    $out/bin/invidious --help
> +    $out/bin/invidious --version

Hmm not really. This outputs a JSON containing, among other pieces of data, a version like `2024.02.18-e8a3698`, which doesn't match the package version of `0.20.1-unstable-2024-02-18`. This was more of a debug output for myself to make sure the changes to how the version is parsed and substituted in the source code are correct.
