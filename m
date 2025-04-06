From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 07:34:24 +0000
Message-ID: <396168.c2781285645@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781285645
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once there's declarative policy generation then I think we can answer the question of how does SELinux affect people's machines.

I disagree, we should do that before any of this lands; there's no point in doing all this prep work only for the best path forward to be a revert, because it wasn't properly tested.

And there's still no evidence that a Nix store operation (e.g. `--repair`) won't land users with a broken system if they have a policy enabled (assuming the option we go with is to add SELinux xattrs post-store add, which I'm not a fan of to begin with).
