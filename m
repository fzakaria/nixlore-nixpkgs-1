From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 02 Feb 2025 19:09:21 +0000
Message-ID: <355847.c2629517606@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2629517606
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When "Eval / Comparison" can't find the "run" on the target commit, it will silently **pass** the job, but "Eval / Tag" will be skipped. In this case, we don't get any rebuild labels, rebuild status, maintainer pings.

Random example: https://github.com/NixOS/nixpkgs/actions/runs/12954374703/job/36136463837

I'd argue that we should **fail** in this case, because this is not expected.

Edit: Opened #378909 to do just that.
