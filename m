From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 21 Dec 2024 14:28:40 +0000
Message-ID: <303849.c2558137231@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2558137231
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eval worked locally before, but now has an infinite recursion.

This only happens on darwin and seems to be related to pkgsLLVM.

bisecting leads me to f28cc72d5d3d2d82f0fcd343910dfd852d203093. Pretty sure this only surfaced the problem, by evaluating more things for darwin than before, but didn't introduce the infinite recursion itself.

Needs more investigation.

> What is the evaluation memory increase of this pull request?

| chunk | master | no test     | with test   | after fix |
|-------|--------|-------------|-------------|-------------|
| 0     | 5.5 GB | **15.2 GB** | 15.2 GB     | 5.5 GB |
| 1     | 4.0 GB | **14.4 GB** | 14.6 GB     | 4.0 GB |
| 2     | 1.3 GB | 1.3 GB      | 1.3 GB      | 1.3 GB |
| 3     | 4.0 GB | **13.2 GB** | 13.2 GB     | 4.0 GB |
| 4     | 2.8 GB | **12.1 GB** | 12.1 GB     | 2.8 GB |
| 5     | 5.0 GB | **15.7 GB** | 15.7 GB     | 5.1 GB |
| 6     | 2.8 GB | 2.8 GB      | 2.8 GB      | 2.8 GB |
| 7     | 3.6 GB | **12.7 GB** | 12.7 GB     | 3.6 GB |
| 8     | 6.8 GB | **16.4 GB** | **28.9 GB** | **18.9 GB** |
| 9     | 3.4 GB | **13.4 GB** | 13.4 GB     | 3.4 GB |

(Edit: Added "after fix" after force push below)

Quite a bit :D

So yes, the tests add some more in chunk 8. But almost every chunk has much more already without tests.

Clearly, that's not OK. Will investigate where that comes from.
