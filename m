From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 08 Jul 2025 18:04:46 +0000
Message-ID: <421313.c3049849466@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#issuecomment-3049849466
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out it was a bit more difficult than that. Ended up moving to `transformDrv` as `extendDrvArgs` doesn't provide access to `previousAttrs`, and everything I tried with only access to `finalArgs` and the original `args` either didn't work or gave me infinite recursion.

IIUC, you would like to override `hash`, right? If so, you should `inherit hash` and use `finalAttrs.hash` elsewhere.

I made a minimal PR #423539 to address it.
