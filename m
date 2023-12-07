From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Thu, 07 Dec 2023 11:42:39 +0000
Message-ID: <268618.c1845194882@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1845194882
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Princemachiavelli can I push some changes to this PR directly or should I push to another branch and let you cherry-pick? Anyway here's my branch that builds on top of this: https://github.com/NixOS/nixpkgs/compare/master...andresilva:nixpkgs:ipu6-updates
Some of the stuff there isn't entirely necessary (e.g. update of v4l2loopback and ivsc-driver), and the `LD_LIBRARY_PATH` should be replaced with patching `ipu6-camera-hal` directly as suggested by @flokli (assuming we can make it work). The only thing missing is just making `v4l2-relayd` work 😒.

I can also prepare a script to test the camera (without `v4l2-relayd`) to check whether this makes the camera work for some of the folks in https://github.com/NixOS/nixpkgs/issues/225743.
