From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Allow UsePAM being null
Date: Fri, 28 Nov 2025 22:58:46 +0000
Message-ID: <417055.c3590668047@nixpkgs.nixlore.dev>
In-Reply-To: <417055@nixpkgs.nixlore.dev>
References: <417055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417055#issuecomment-3590668047
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to avoid future regressions. Consider adding a test for this case to our OpenSSH tests. We already have one for UsePAM=false:

@tomfitzhenry I finally revisited this PR and realized that by changing the current test, we catch such a regression (because it's an eval error).
It also effectively doesn't reduce test coverage compared to before, as running with PAM explicitly disabled should be the same to when the package is compiled without support for it.
