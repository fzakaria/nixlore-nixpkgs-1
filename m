From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: use upstream patch, use `finalAttrs` pattern and remove `with lib;`
Date: Tue, 07 Jan 2025 01:30:11 +0000
Message-ID: <371519.c2574221649@nixpkgs.nixlore.dev>
In-Reply-To: <371519@nixpkgs.nixlore.dev>
References: <371519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371519#issuecomment-2574221649
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow remembered why I didn't go with `fetchpatch` in the first place. The patch from lxde doesn't apply here since we are using the sourceforge distribution, I wasn't able to find an upstream patch that addresses the gcc 14 incompatible-pointer-types for the sourceforge version, so I vendored it. Since I'm at it, I'll just change this PR to a minor refactor to use `finalAttrs` pattern and remove `with lib;`

Btw thanks for the comments. If y'all think there's the need to address [these](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20env%20NIX_CFLAGS_COMPILE%20%3D%20%22-Wno-error%3Dincompatible-pointer-types%22&type=code) right away, plz lmk and I'm happy to shepherd the changes
