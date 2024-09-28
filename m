From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2024.8.6 -> 2024.9.27
Date: Sat, 28 Sep 2024 08:45:31 +0000
Message-ID: <345013.rc1779446106@nixpkgs.nixlore.dev>
In-Reply-To: <345013.r2334971018@nixpkgs.nixlore.dev>
References: <345013@nixpkgs.nixlore.dev> <345013.r2334971018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345013#discussion_r1779446106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
> @@ -29,6 +29,8 @@ buildPythonPackage rec {
>      # time. This is nondeterministic.
>      sed -i 's/with self.assertCompletesWithin.*:/if True:/' \
>        tests/legacy/test_protocol.py
> +    sed -i 's/def test_close_server_keeps_handlers_running(/def skip_test_close_server_keeps_handlers_running(/' \

This should be using substituteInPlace
