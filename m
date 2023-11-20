From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.mitmproxy-macos: 0.3.11 -> 0.4.1, python311Packages.mitmproxy-rs: 0.3.11 -> 0.4.1
Date: Mon, 20 Nov 2023 20:30:18 +0000
Message-ID: <268757.rc1399717423@nixpkgs.nixlore.dev>
In-Reply-To: <268757.patch.0c9c221a06a1@nixpkgs.nixlore.dev>
References: <268757@nixpkgs.nixlore.dev> <268757.patch.0c9c221a06a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268757#discussion_r1399717423
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -113,10 +114,12 @@ buildPythonPackage rec {
> [...]
>      "test_roundtrip_big_integer"
> -
>      "test_wireguard"
>      "test_commands_exist"
>      "test_statusbar"
> +    # AssertionError: Playbook mismatch!
> +    "test_untrusted_cert"
> +    "test_mitmproxy_ca_is_untrusted"

looks like those 2 indeed fail in nixpkgs, only on small error test/exception mismatches (different dependencies from upstream?). I guess fair enough to exclude more as long as enough positive tests are still present
