From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Mon, 04 Nov 2024 11:15:09 +0000
Message-ID: <349469.c2454440228@nixpkgs.nixlore.dev>
In-Reply-To: <349469@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#issuecomment-2454440228
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me on both, `x86_64-linux` and `aarch64-darwin` :tada: (after a tiny rebase)

Still think `revisionOverrides` would be a good addition, but that could be done in an follow up PR. Another thing we should consider is to wrap `python3.pkgs.playwright` with `PLAYWRIGHT_BROWSERS_PATH` by default. I currently have to specify those manually, i.e.:

```
export PLAYWRIGHT_BROWSERS_PATH=$(nix build --no-link --print-out-paths .\#legacyPackages.x86_64-linux.playwright-driver.browsers)
nix run .\#legacyPackages.x86_64-linux.python3.pkgs.playwright -- open nixos.org -b ff
```
