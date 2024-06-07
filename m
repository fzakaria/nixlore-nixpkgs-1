From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] electron{,-bin}: add passthru.dist attribute and use treewide
Date: Fri, 07 Jun 2024 16:11:56 +0000
Message-ID: <313442.c2155139838@nixpkgs.nixlore.dev>
In-Reply-To: <313442@nixpkgs.nixlore.dev>
References: <313442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313442#issuecomment-2155139838
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yayayayaka Not sure if this is expected, but I didn't get any builds on x86_64 at least.
>
> Result of `nixpkgs-review pr 313442` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
>
>   3 packages marked as broken and skipped:
>
>
- electron-fiddle
>
- ride
>
- teams-for-linux
>
>

This is expected since darwin doesn't have an extra layer of indirection, since it uses electron-bin as the electron package.

Linux only has rebuilds because packages are now using electron-unwrapped's directory instead of the wrapped electron's directory (which is just a symlink to the directory of unwrapped)
