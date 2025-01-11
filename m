From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: run when base branch changed
Date: Sat, 11 Jan 2025 21:01:27 +0000
Message-ID: <372475.c2585406947@nixpkgs.nixlore.dev>
In-Reply-To: <372475@nixpkgs.nixlore.dev>
References: <372475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372475#issuecomment-2585406947
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested the concepts, but not the final PR in that constellation, yet.

Now tested. Forgot to pass through permission for the tag job, fixed.

It works. Here's how:

- When changing the title of a PR, we get a single skipped job:
![20250111-215242-061778333](https://github.com/user-attachments/assets/7406a942-1afa-46a7-92ff-2675045dfd67)
  Because this is triggered via a different workflow file, the successful jobs from before are still visible and are not removed.
- When changing the base branch of the PR, we get additional jobs. Example:
![20250111-215609-456517845](https://github.com/user-attachments/assets/c576658e-29db-479b-8ff5-7d660020e455)
All the jobs that are new for the base branch change are prefixed with "Edited / Base /". In this example we can see that the old job from before are also not replaced, thus the eval from before is still running. We can't prevent them from still showing up, but we can eventually skip the jobs that are still running with something like https://github.com/NixOS/nixpkgs/pull/357990#discussion_r1911969908.

Not visible on the second screenshot, yet: We are also running eval again after the base branch change, which is the point of all of this:
![20250111-215947-822711236](https://github.com/user-attachments/assets/3d42d429-482a-4af3-a90c-c0dbdfbb9b86)

All of that happened in https://github.com/wolfgangwalther/nixpkgs/pull/632.
