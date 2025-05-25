From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: make getFirstOutput support strings
Date: Sun, 25 May 2025 13:15:01 +0000
Message-ID: <410779.c2907820595@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779#issuecomment-2907820595
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `rg 'outputBin = "dev'` detects 45 unique nix files, including `pkgs/development/libraries/gtk/4.x.nix`.

I agree that the eval overhead is not pretty. Would you prefer we switch to `pkg.${pkg.outputBin} or pkg.bin or ...` chains to avoid all the list allocations, or would you prefer we `passthru` the `dev` output as `bin` in each package instead?
