From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pict-rs_0_3: drop
Date: Tue, 20 Aug 2024 19:34:16 +0000
Message-ID: <336077.c2299620134@nixpkgs.nixlore.dev>
In-Reply-To: <336077@nixpkgs.nixlore.dev>
References: <336077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336077#issuecomment-2299620134
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it’s unfortunate, I’m sorry :( We had 0.4 before the release of 24.05, but the bump happened without being mentioned in the release notes AFAIK.

`stateVersion` was probably never the right thing here since the migration can be done automatically and we can’t really maintain and patch an endlessly‐growing set of versions just to keep rollback working when the upstream migration code doesn’t keep that compatibility. Any users still on 0.3 were in a bad spot already before this PR, but hopefully the migration instructions can help them get out of it.

Ideally upstream would restore the 0.3 migration code to 0.5, but I don’t know how complicated that would be. cc @asonix
