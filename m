From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Tue, 04 Feb 2025 08:03:29 +0000
Message-ID: <302688.c2633156328@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2633156328
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you probably want to overwrite the the openssh inputs of those packages instead of doing a global overwrite. Also many tools also use libssh.

Sure, then I will have `git' = git.override { openssh = opensshWithKerberos; }`, but next thing I'll have to do is `pass' = pass.override { git = git'; }` and so on and so forth. It'll just keep spiraling out of control this way with extra overrides everywhere.

As far as I know libssh has no overlap with openssh. When I searched nixpkgs, I explicitly searched for "openssh". Packages depending on libssh were not affected by this change.
