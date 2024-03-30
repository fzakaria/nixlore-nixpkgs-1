From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Sat, 30 Mar 2024 23:49:22 +0000
Message-ID: <300055.c2028499136@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2028499136
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After testing, I did not observed any of the signs the Trojan exists within NixOS. Under certain configurations, if the Trojan exists, SSHD will take up to .5s longer then in others. Valgrind also did not  report any memory leaks from SSHD and according to Strace, SSHD never called upon liblzma.

All tests were preformed on a very up to date NixOS unstable and a purposefully infected Kali Linux VM. The behaviors in both were completely different. However, I do not truly understand this attack, and there could be far more at play then I know.

TL;DR: I preformed some tests on the effected programs, and as far as I can tell, the vulnerable code was never shipped in NixOS, but I cannot say for sure.
