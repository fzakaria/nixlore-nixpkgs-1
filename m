From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 12:14:24 +0000
Message-ID: <417512.r2935384487@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#pullrequestreview-2935384487
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely a better approach than I proposed (https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2979931843 and https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2980002001)!

> One thing that is not taken into account is the artifact download, because it happens via the separate `artifactClient` and thus doesn't use the limiter. I'll look into that again, but I think it's not possible to share the octokit instance for both :/.

I think having a conservative bottleneck _should_ help with this, although there will be edge-cases I've not considered.
