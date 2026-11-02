From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<pkg>.overridePythonAttrs { .. }` does not support `.override`
Date: Mon, 02 Nov 2026 17:40:54 +0000
Message-ID: <370936.c6584011020@nixpkgs.nixlore.dev>
In-Reply-To: <370936@nixpkgs.nixlore.dev>
References: <370936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370936#issuecomment-6584011020
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same kind of issue as issue #447012. It is result from `lib.makeOverridable` not handling overriders other than `<pkg>.overrideAttrs` and `<pkg>.overrideDerivation`, and is not something addressable on the `python-packages-base.nix`-side.
* Issue #447012

My proposed solution is PR #454997, which teaches `lib.makeOverridable` to observe a new attribute `<pkg>.__overriders`, which is a list of overrider names.
`makeScope` and `makeOverridablePythonPackage` can then add the overrider names they provide to the list, and `lib.makeOverridable` will handle them.
* PR #454997
