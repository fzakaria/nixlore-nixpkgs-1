From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: include pre-defined spam-filter
Date: Sun, 23 Jun 2024 22:14:04 +0000
Message-ID: <321828.c2185339417@nixpkgs.nixlore.dev>
In-Reply-To: <321828@nixpkgs.nixlore.dev>
References: <321828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321828#issuecomment-2185339417
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i found the issue.
Since we migrated to the upstream systemd unit we run the preStart as root (actually not sure why) , we have `User` and `Group` set to the correct user via upstream unit and our  `StateDirectory` also has the right permission.

What we could do (nextcloud module does similar) is creating the folders via tmpfiles.d, that fixes the test for me.
Any opinions about that?
