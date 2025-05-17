From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 17.11.0 -> 18.1.0
Date: Sat, 17 May 2025 23:45:00 +0000
Message-ID: <407661.c2888641494@nixpkgs.nixlore.dev>
In-Reply-To: <407661@nixpkgs.nixlore.dev>
References: <407661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407661#issuecomment-2888641494
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to punch out another test to fix builds.

- OfBorg
  - [x86_64-linux](https://logs.ofborg.org/?key=nixos/nixpkgs.407661&attempt_id=0ac08321-f279-4f25-904e-1517d9b23465)
  - [aarch64-linux](https://logs.ofborg.org/?key=nixos/nixpkgs.407661&attempt_id=a3fe4d29-d480-4eed-87d9-57baef7367b7)
  - [aarch64-darwin](https://logs.ofborg.org/?key=nixos/nixpkgs.407661&attempt_id=9a2a1040-dfc4-46da-9bf2-a64c103b366c)

https://gitlab.com/gitlab-org/gitlab-runner/-/blame/v18.0.0/commands/multi_test.go?ref_type=tags#L26

Seems like this hasn't been touched for awhile though. Not sure what changed or if this is just a flaky test (might have a race condition).
