From: "ARizzo35" <ARizzo35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dt overlay filter globbing
Date: Tue, 03 Dec 2024 06:49:10 +0000
Message-ID: <361336.c2513694109@nixpkgs.nixlore.dev>
In-Reply-To: <361336@nixpkgs.nixlore.dev>
References: <361336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361336#issuecomment-2513694109
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not correct either. The old version did something very weird, where non-glob patterns would also match. Your current solution would not apply `{ filter = "foo" }` to `foo.dts`. I'm not sure it's worth reimplementing bash globbing quirks for this.

Old version as in pre 24.11? I can add the string in file check as well so it'll match on both.

Or should the option description/example be updated instead? I'd rather keep the glob matching otherwise the filter will need to be updated in downstream places as well that are being used.
