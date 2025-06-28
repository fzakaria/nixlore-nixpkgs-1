From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Sat, 28 Jun 2025 19:28:04 +0000
Message-ID: <420797.c3015995359@nixpkgs.nixlore.dev>
In-Reply-To: <420797@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#issuecomment-3015995359
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce:

- rebase this back on master so it's actually reasonable to build
- `nix build -f . rustc.unwrapped`
- `objdump -d` it
- Skip the `.plt`, go to `.text`
- Check assembly code

Expected: frame pointers are used. Actual: doesn't seem to be used.
