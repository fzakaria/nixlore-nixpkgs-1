From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Wed, 10 Apr 2024 08:19:30 +0000
Message-ID: <302300.c2046876879@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2046876879
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an improved version of the original patch that fixes the VM image builder. Pushed another commit which actually uses zstd to compress firmware.

Will rebuild my infra once again with these two patches to see if I find more problems and how well it works out.

There's a ~11% increase (440M -> 490M) in linux firmware now. Perhaps we want to make the behavior configurable here?
I played around a bit with the flags for zstd, but with a very high compression level (15) I only got it down to 483M.

Will write something to the release notes later.

Also cc @fpletz.
