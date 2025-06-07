From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: disable memlocking when building with PAM support
Date: Sat, 07 Jun 2025 17:25:25 +0000
Message-ID: <411653.c2952782078@nixpkgs.nixlore.dev>
In-Reply-To: <411653@nixpkgs.nixlore.dev>
References: <411653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411653#issuecomment-2952782078
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we enable this again, we will simply do so in the sshd process which does not have lots of memory allocation due to PAM modules. There is already a patch that limits the scope of the memlock to the sshd process which will land in the next release, which is what we originally expected given that the session login happens in a new process. So, for most people, it was already working there. If sshd started at all (which, for everyone AFAIK, it did) then it was already working.

The changelog entry was not clear about whether it simply applied to the sshd process (which was my original impression, based on reading it, it seemed like that would have been the saner approach). But, that code that didn't look risky if it was compiled into sshd actually applied to the session process too. Debian ran into the same footgun and had to turn it off.

So, yeah, the problem was the assumption that they were splitting the processes in part because they could just apply the mlock rules to sshd. Apparently not, but someone brought it up on the mailing list and I assume 10.0p3 will let us turn it back on. It also would only come up in NixOS tests that use certain PAM modules for SSH authentication, which would have been a very obvious failure, but they don't seem to be in the passthru, so didn't come up.
