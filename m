From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Sun, 18 Aug 2024 12:11:31 +0000
Message-ID: <335016.c2295239532@nixpkgs.nixlore.dev>
In-Reply-To: <335016@nixpkgs.nixlore.dev>
References: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016#issuecomment-2295239532
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can replace this with:
```
save_umask=$(umask)
umask 077
(the old command)
umask $save_umask
```
Testing it now.
