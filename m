From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemctl kexec` stopped working
Date: Wed, 02 Oct 2024 17:22:08 +0000
Message-ID: <345978.c2389210134@nixpkgs.nixlore.dev>
In-Reply-To: <345978@nixpkgs.nixlore.dev>
References: <345978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345978#issuecomment-2389210134
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemctl start kexec.target` does still work as expected. Perhaps we should just update the docs.

Problem is that `systemctl kexec` checks if a kernel and bails out if there isn't any. 

It didnt use to do that. And that would mean `prepare-kexec.service` would get pulled in just in time to load the kernel
