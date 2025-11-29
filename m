From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Allow UsePAM being null
Date: Sat, 29 Nov 2025 00:03:55 +0000
Message-ID: <417055.c3590720388@nixpkgs.nixlore.dev>
In-Reply-To: <417055@nixpkgs.nixlore.dev>
References: <417055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417055#issuecomment-3590720388
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woo, I'm glad to see more activity on this PR.

> It also effectively doesn't reduce test coverage compared to before, as running with PAM explicitly disabled should be the same to when the package is compiled without support for it.

I've seen enough unfortunate evaluation errors that are sensitive to null vs false that it'd be really nice if we had both test cases.

I wouldn't usually be so pedantic, but for SSH I think the risk of breaking it is too high.

More thoughts:

* the initrd has some OpenSSH integration. I suspect this PR is unrelated, but I'll check.

* If/when you disable PAM (via null or false) IIRC, OpenSSH will only permit login to a hsert if it thinks the user is active, which it decides via existence of a password, regardless of Permit password. This caught me out, since I don't usually have a root password, but I do SSH to root. I don't think this PR needs to do anything different here, but just an FYI.
