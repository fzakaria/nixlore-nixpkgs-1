From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nv-codec-headers: recreate under by-name"
Date: Sun, 07 Jul 2024 13:53:10 +0000
Message-ID: <325242.c2212458702@nixpkgs.nixlore.dev>
In-Reply-To: <325242@nixpkgs.nixlore.dev>
References: <325242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325242#issuecomment-2212458702
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don' think the main issue is `pkgs/by-name`.
It's just `callPackage` being `callPackage`
You would have encountered the same issue in a package that's not in `by-name`, since you're supposed to call packages with `callPackage` anyways.

The fact that the package broke was because they also refactored the code.
The main issue was just having `sources` being present in the override-able argument list.
(Which, IMO, should have just be placed into the `let in` block, since you would probably only  ever have to override the `majorVersion` anyways)
