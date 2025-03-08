From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restate: 1.1.6 -> 1.2.1
Date: Sat, 08 Mar 2025 18:04:17 +0000
Message-ID: <382395.c2708422280@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2708422280
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syncing this branch with master and skipping these tests seem to have worked. Will try without skipping tomorrow.

```nix
  checkFlags = [
    "--skip replicated_loglet"
    "--skip fast_forward_over_trim_gap"
  ];
```

> Are the tests also behaving poorly with the version we currently have in nixpkgs?
If not, it could be worth it to bisect the issue.

They were doing fine. The only issue is that even with bisect it will take a long time to find the problematic commit because of how slow builds are.
