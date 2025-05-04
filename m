From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: arm64 and Darwin ZHF fixes
Date: Sun, 04 May 2025 23:11:52 +0000
Message-ID: <404240.rc2072736120@nixpkgs.nixlore.dev>
In-Reply-To: <404240.patch.f2e528f86be1@nixpkgs.nixlore.dev>
References: <404240@nixpkgs.nixlore.dev> <404240.patch.f2e528f86be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404240#discussion_r2072736120
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/ponyc/disable-networking-tests.patch b/pkgs/by-name/po/ponyc/disable-networking-tests.patch
> @@ -1,16 +1,42 @@
> [...]
> ++    // (@numinit): only this test works in the Nix sandbox:
> +     test(_TestTCPConnectionFailed)
> +-    test(_TestTCPExpect)
> +-    test(_TestTCPExpectOverBufferSize)
> +-    test(_TestTCPMute)
> +-    test(_TestTCPProxy)
> +-    test(_TestTCPUnmute)
> +-    test(_TestTCPWritev)

Up for discussion: these technically all worked in the Linux sandbox, but all failed in the OS X sandbox. Felt safer to just disable them all since a handful of them have been flaky before.
