From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] choose-gui: fix build
Date: Wed, 13 Nov 2024 01:49:48 +0000
Message-ID: <355550.c2472149756@nixpkgs.nixlore.dev>
In-Reply-To: <355550@nixpkgs.nixlore.dev>
References: <355550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355550#issuecomment-2472149756
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildInputs` should be removed as they no longer do anything, and I’d be tempted to try without `-arch ${stdenv.hostPlatform.darwinArch}` as well. Otherwise, LGTM although `HOME=$(mktemp -d)` would be more elegant/idiomatic.
