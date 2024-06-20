From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Thu, 20 Jun 2024 11:06:41 +0000
Message-ID: <321076.c2180408260@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2180408260
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That won't work because those packages are essential for running the program, while the `extraPackages` option is meant for users to add their own **extra** packages.

From the example above, having `extraPackages = [ exiftool ];` will just replace `[ file jq ... ]`.

That said, we already have all the tools grouped together in `runtimePaths`, both the default and user-defined ones.
