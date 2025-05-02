From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: disable test_httprettish_httpx_session on darwin
Date: Fri, 02 May 2025 18:15:48 +0000
Message-ID: <400644.rc2071983600@nixpkgs.nixlore.dev>
In-Reply-To: <400644.patch.70c1259f96f8@nixpkgs.nixlore.dev>
References: <400644@nixpkgs.nixlore.dev> <400644.patch.70c1259f96f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400644#discussion_r2071983600
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
> @@ -78,15 +79,19 @@ buildPythonPackage rec {
> [...]
> +      "test_truesendall_with_dump_from_recording"
> +      "test_aiohttp"
> +      "test_asyncio_record_replay"
> +      "test_gethostbyname"
> +      # httpx read failure
> +      "test_no_dangling_fds"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [

Should add a note on here about why you're disabling the test, also makes it easier to spot when this should be removed ie a bump to a newer fixed version. Instead of leaving it perpetually disabled
