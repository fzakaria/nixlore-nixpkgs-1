From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Thu, 02 Jan 2025 15:52:22 +0000
Message-ID: <370232.c2567986416@nixpkgs.nixlore.dev>
In-Reply-To: <370232@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#issuecomment-2567986416
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implementation fixes the fixed point arguments taken by `mkPython*` before passing down instead of leaving it to `stdenv.mkDerivation`. This makes the semantics completely different from that provided by `stdenv.mkDerivation` or `overrideAttrs` -- The `finalAttrs` here will be that of `<pkg>.overridePythonAttrs (finalAttrs: previousAttrs: { })` (if we add such support) instead of `<pkg>.overrideAttrs (finalAttrs: previousAttrs: { })`.

One significant drawback is the lack of `finalAttrs.finalPackage`. While we can also re-implement the `finalPackage` here, that would make us depend more on custom overriders like `overridePythonAttrs`.

Update:

As @TomaSajt suggests, it's not even something like `overridePythonAttrs (finalAttrs: previousAttrs: { })`, since the `finalAttrs` here doesn't get updated after overriding.
