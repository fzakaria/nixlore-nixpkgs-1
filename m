From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: remove dependencies on build time only dependencies
Date: Fri, 12 Sep 2025 17:16:49 +0000
Message-ID: <423266.r3217980824@nixpkgs.nixlore.dev>
In-Reply-To: <423266@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266#pullrequestreview-3217980824
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you give a rationale for why the copy-libtool-files-... patch is needed in the first place, please?

After rebasing this patch on master and comparing the closure to the closure of a php84 from that master, it looks like the two dependencies that are gone are `file` and `bison`. According to `nix why-depends`, `ltmain.sh` is the only file referencing that. So I don't really understand why the surroundings, short of the `rm` in line 339 are needed?
