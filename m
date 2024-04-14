From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages: drop engineering sample only ISAs
Date: Sun, 14 Apr 2024 09:47:33 +0000
Message-ID: <303994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303994
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ROCm builds take a long time and their outputs are quite large. It was pointed out in https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2032791130 that there are some engineering sample only ISAs for  MI300, which we could drop.
> [...]
> If you need to cut down on size, you could consider dropping gfx940 and gfx941. Those ISAs were used for early engineering samples, but all final MI300 hardware uses the gfx942 ISA.

I think we should verify this info, check what other distributions are doing and test out what this approach gets us in terms of size and build times.

@ulrikstrid suggested this might make sense to do, even if we compress the output of ROCm.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303994
