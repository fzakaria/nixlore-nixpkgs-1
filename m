From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: disable failing tests
Date: Mon, 14 Apr 2025 07:13:31 +0000
Message-ID: <398434.rc2041544461@nixpkgs.nixlore.dev>
In-Reply-To: <398434.rc2041211456@nixpkgs.nixlore.dev>
References: <398434@nixpkgs.nixlore.dev> <398434.rc2041211456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398434#discussion_r2041544461
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -102,6 +102,12 @@ rustPlatform.buildRustPackage rec {
>      "--skip=smtp::inbound::data::data"
>      # Expected "X-My-Header: true" but got Received: from foobar.net (unknown [10.0.0.123])
>      "--skip=smtp::inbound::scripts::sieve_scripts"
> +    # thread 'smtp::outbound::lmtp::lmtp_delivery' panicked at tests/src/smtp/session.rs:313:13:

No the next line is from the same error message (same as with the other two comments that belong to one failing test)
