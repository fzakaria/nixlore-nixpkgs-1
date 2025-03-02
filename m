From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: support `lib.extendMkDerivation`
Date: Sun, 02 Mar 2025 21:37:06 +0000
Message-ID: <385830.c2692920058@nixpkgs.nixlore.dev>
In-Reply-To: <385830@nixpkgs.nixlore.dev>
References: <385830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385830#issuecomment-2692920058
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Going through the diff, this PR seems to change the way `vendorHash` gets overridden. The build helpers previously supports `<php package>.overrideAttrs { vendorHash = <new hash>; }`, but now the overriding is only possible via overriding `composerVendor`.

If this interface change is intended, there should be a release note entry under the "Backward incompatibility" sub-section. If not, it is easy to fix -- just add back the `finalAttrs` inheritance of `cargoHash`.
