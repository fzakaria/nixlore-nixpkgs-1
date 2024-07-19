From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 126.0.6478.126 -> 126.0.6478.182
Date: Fri, 19 Jul 2024 15:56:07 +0000
Message-ID: <328359.c2239505923@nixpkgs.nixlore.dev>
In-Reply-To: <328359@nixpkgs.nixlore.dev>
References: <328359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328359#issuecomment-2239505923
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can `nixosTests.chromium` be added here as well in `passthru.tests.smoketest`?

> I ran the test locally but the test seemed to run on chromium, not Google-Chrome.

You can test `google-chrome` via `nix-build nixos/tests/chromium.nix -A chrome-stable`.

You just need to make your own entrypoint in `nixos/tests/all-tests.nix` if you want to reference it in `pkgs/by-name/go/google-chrome/package.nix`' `passthru.tests` as `nixosTests`.

See https://github.com/NixOS/nixpkgs/blob/ad0111043c09f7d0f6b9f039882cbf350d4f7d49/pkgs/applications/networking/browsers/chromium/README.md#updating-chromium and https://github.com/NixOS/nixpkgs/blob/ad0111043c09f7d0f6b9f039882cbf350d4f7d49/nixos/tests/chromium.nix#L4-L12 and https://github.com/NixOS/nixpkgs/blob/ad0111043c09f7d0f6b9f039882cbf350d4f7d49/nixos/tests/all-tests.nix#L194
