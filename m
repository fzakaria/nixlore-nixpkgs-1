From: "elpdt852" <elpdt852@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: don't prefer hashed mirrors by default
Date: Mon, 16 Jun 2025 20:06:00 +0000
Message-ID: <405149.c2977958141@nixpkgs.nixlore.dev>
In-Reply-To: <405149@nixpkgs.nixlore.dev>
References: <405149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405149#issuecomment-2977958141
X-GitHub-Login: elpdt852
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt We hit this change internally and just wanted to share a data point. For some context, we host our internal Nix cache so we don't benefit from `cache.nixos.org` narinfo-style substitution.

Sometimes the contents of the URL changes in a way (say GitHub changes `.patch` formatting) that causes a hash mismatch, but a point-in-time copy is available in `tarballs.nixos.org` which actually hosts a significant amount of the FODs. I believe nix-infra or somewhere crawls FODs using the [find-tarballs.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/find-tarballs.nix) and uploads them there.

After this change, we're left with either modifying the FOD hash or maintaining a patch reverting this change. In a way this was a breaking change for us, but I understand we may be a bespoke usecase.
