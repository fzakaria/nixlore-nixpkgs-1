From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dt overlay filter globbing
Date: Tue, 03 Dec 2024 06:38:22 +0000
Message-ID: <361336.r2474708008@nixpkgs.nixlore.dev>
In-Reply-To: <361336@nixpkgs.nixlore.dev>
References: <361336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361336#pullrequestreview-2474708008
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not correct either. The old version did something very weird, where non-glob patterns would also match. Your current solution would not apply `{ filter = "foo" }` to `foo.dts`. I'm not sure it's worth reimplementing bash globbing quirks for this.
