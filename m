From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sun, 26 May 2024 18:12:09 +0000
Message-ID: <303849.c2132304066@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2132304066
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall, I can find 5 different approaches how to do deal with those package sets:
- Get rid of all of them and force users to pass arguments to nixpkgs.
- Get rid of them when nested. `pkgsStatic` exists, but `pkgsCross.XYZ.pkgsStatic` is forbidden (either undefined or throwing an error).
- Status quo: Have them, but let them compose badly.
- Change them to always override all previous settings. So `pkgsCross.XYZ.pkgsStatic` would **not** be cross anymore, but just the same as `pkgsStatic` directly.
- Make them compose well. `pkgsCross.XYZ.pkgsStatic` would do exactly what you'd expect it to do.

Obviously, I'm in favor of the last option.

Once we agree on where this should go, we can look into how to make this nicer architecturally.
