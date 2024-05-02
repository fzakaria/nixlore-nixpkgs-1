From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Thu, 02 May 2024 14:43:22 +0000
Message-ID: <308138.c2090683093@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2090683093
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That might better signal our support goal, though I am genuinely clueless about how it might interact with John's beautiful splices.

I think it should be fine.

If you are saying `pkgs/os-specific/bsd/freebsd/versions.nix` should define the whitelisted shorthands (like `freebsd13`, `freebsd14`, `freebsdGit`, etc.) that's fine. The only requirement is that `generateSplicesForMkScope` be given the attribute path to where the package set ends up being bound, whatever that may be.
