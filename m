From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2024-01-29 -> 0.20.1-unstable-2024-02-18, cleanup
Date: Mon, 19 Feb 2024 19:01:44 +0000
Message-ID: <289943.rc1494937386@nixpkgs.nixlore.dev>
In-Reply-To: <289943.patch.b04abddbaada@nixpkgs.nixlore.dev>
References: <289943@nixpkgs.nixlore.dev> <289943.patch.b04abddbaada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289943#discussion_r1494937386
X-GitHub-Login: kirillrdy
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

no need to chage, but this is usually done via https://nixos.org/manual/nixpkgs/stable/#tester-testVersion
