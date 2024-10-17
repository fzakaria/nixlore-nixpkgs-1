From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/minimal: set fonts.enableDefaultPackages which was previously set by environment.noXLibs
Date: Thu, 17 Oct 2024 07:06:26 +0000
Message-ID: <341734.c2418731956@nixpkgs.nixlore.dev>
In-Reply-To: <341734@nixpkgs.nixlore.dev>
References: <341734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341734#issuecomment-2418731956
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.ssh.setXAuthLocation` is set with `lib.mkDefault` in both places. The default in this profile should have its priority adjusted to lose to that one, I guess. Or it could just be removed, since it looks like it’d be `false` in the obvious cases anyway.
