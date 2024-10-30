From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interactive tests leave files in `/tmp`, causing problems for other users
Date: Wed, 30 Oct 2024 12:16:17 +0000
Message-ID: <352146.c2446943123@nixpkgs.nixlore.dev>
In-Reply-To: <352146@nixpkgs.nixlore.dev>
References: <352146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352146#issuecomment-2446943123
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frontear I don't think the issue you linked is relevant here, because interactive tests are not run by Nix, but by a user directly.

I believe the intention was to allow tests to reuse this data between runs if needed. Maybe it would be better to put them in `$TMPDIR/nixos-test-$USER/{xchg,vm-state-*,vde?.ctl,...}` instead. This would keep them predictable while isolating them for the user.

Another option is to setup separate `/tmp` for each user using `pam_mktemp` or `pam_namespace` on shared Linux machines. macOS already does pretty much the same.
