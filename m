From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Fri, 29 Mar 2024 19:46:51 +0000
Message-ID: <300055.c2027671223@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2027671223
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `sshd` on NixOS is (probably?) not affected according to the bash script from the bottom of that mail.
> 
> without modifying it, it outputs nothing for me, and it should say "probably unaffected" or something like that

`ldd $(which sshd) | grep liblzma` failed. We don't seem to pull in `xz` as a dependency of `openssh`, though.
