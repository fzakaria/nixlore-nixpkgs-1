From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Tue, 13 May 2025 09:17:13 +0000
Message-ID: <385366.c2875680276@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2875680276
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, now I see why it's not working for your second machine: the build environment inherits env vars from the daemon if possible (its unset by default), but in single user mode it inherits from the user running the command...

We'll merge one of the half-fix PRs soon, so it should work afterwards, but we will try to figure out a more permanent solution with cooperation with people on the nix development side.
