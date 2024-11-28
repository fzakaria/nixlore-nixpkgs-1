From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Thu, 28 Nov 2024 06:18:14 +0000
Message-ID: <359641.c2505341599@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#issuecomment-2505341599
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it maybe make sense to keep `CGO_ENABLED` as part of the interface here like `GOFLAGS`, just because it’s so ubiquitous?

It would be easier for now, as you are suggesting.

Still, if we plan to convert build helpers to support fixed-point attributes (`finalAttrs: { ... }`) like `stdenv.mkDerivation` does, the fewer `removeAttrs` the better. (Build helpers without `removeAttrs` can use `overrideAttrs` to achieve out-of-the-box conversion without waiting for #234651.)
