From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` and `nix build` use different TMPDIR for builddirs
Date: Mon, 17 Feb 2025 15:39:04 +0000
Message-ID: <293114.c2663470083@nixpkgs.nixlore.dev>
In-Reply-To: <293114@nixpkgs.nixlore.dev>
References: <293114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293114#issuecomment-2663470083
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this is a Nix issue, not a Nixpkgs issue.

I've been running into the same problem and it seems the key issue here is that when running as root, Nix ignores the daemon entirely, so setting environment variables for it has no effect.

There is now a proper solution to this problem: set build-dir (introduced by https://github.com/NixOS/nix/pull/10312, available in cppnix since 2.22.0 and in Lix since 2.91.0) or temp-dir (Lix-specific, added in https://gerrit.lix.systems/c/lix/+/2103 and released in 2.92.0) in nix.conf (`nix.settings.build-dir = "/var/tmp";` in NixOS).
