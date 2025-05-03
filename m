From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: disable test_httprettish_httpx_session on darwin
Date: Sat, 03 May 2025 13:26:02 +0000
Message-ID: <400644.rc2072395150@nixpkgs.nixlore.dev>
In-Reply-To: <400644.rc2071983600@nixpkgs.nixlore.dev>
References: <400644@nixpkgs.nixlore.dev> <400644.rc2071983600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400644#discussion_r2072395150
X-GitHub-Login: devusb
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

agree -- wasn't clear it was due to upstream bug initially. added.
