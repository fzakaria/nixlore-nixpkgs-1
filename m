From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: document migration version restrictions
Date: Sun, 11 May 2025 14:45:55 +0000
Message-ID: <406169.c2869907700@nixpkgs.nixlore.dev>
In-Reply-To: <406169@nixpkgs.nixlore.dev>
References: <406169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406169#issuecomment-2869907700
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can’t users use an older revision of the channel or flake

@NotAFile thought that `forgejo-10` needed to be in-tree, so that the migration process would be a simple `services.forgejo.package` flip. Just tried to implement what was suggested, but I guess if this doesn't have support by maintainers we should just close the issue as wontfix?

Another problem is that said revision isn't easy to find, as [24.05 only has FJ 7](https://github.com/NixOS/nixpkgs/commits/nixos-24.05/pkgs/by-name/fo/forgejo/package.nix), so users would need to pin to 3bb45b041e7147e2fd2daf689e26a1f970a55d65 to get FJ 10, which, if you don't know about git or the way to find such SHA in github, isn't really trivial.

Now that I think about it, the migration guide doesn't make sense anymore either, since after Gitea `1.23` (which is the current version in nixpkgs unstable) the direct migration path isn't supported anymore. Should we replace it with a notice that migration is strongly discouraged from now on?
