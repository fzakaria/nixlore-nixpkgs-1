From: "raphamorim" <raphamorim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.17 -> 0.2.3
Date: Thu, 19 Dec 2024 12:13:58 +0000
Message-ID: <359621.c2553633260@nixpkgs.nixlore.dev>
In-Reply-To: <359621@nixpkgs.nixlore.dev>
References: <359621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359621#issuecomment-2553633260
X-GitHub-Login: raphamorim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, my guess is that after the split PR got merged, I introduced a test that's flaky.

The grid tests have a lot of unsafe calls of libc and if it breaks will not be logged properly because it's ub, and the test will just close.

My guess is that ci have a pointer alignment different than our machines, I will try to figure this out.
