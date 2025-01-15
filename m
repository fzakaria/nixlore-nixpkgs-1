From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Wed, 15 Jan 2025 22:35:13 +0000
Message-ID: <361006.c2594076250@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2594076250
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've been watching a 50/50 build failure on this package since it started missing binary cache ... i took some time to look today and these flaky tests all rely on inotify which has different limits specified in `sysctl` than in ulimit, and it looks like the nixos default values of `fs.inotify.max_user_watches` and `fs.inotify.max_user_instances` or whatever is on Hydra are not suitable for running these tests.

the graphical-desktop nixosModule sets this to `524288` but the default value is likely unsuitable for a build host, and therein is my 50/50 success rate since my laptop is marked as a build machine in my cluster.

i set the sysctl value to match my laptop on my server and did `nix build --rebuild .#paperless-ngx` against 24.11 checkout a few times between both hosts and it behaves much more consistently.
