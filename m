From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.hypothesis: remove enum34
Date: Fri, 21 Mar 2025 14:07:49 +0000
Message-ID: <389263.c2743481054@nixpkgs.nixlore.dev>
In-Reply-To: <389263@nixpkgs.nixlore.dev>
References: <389263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389263#issuecomment-2743481054
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python2Packages.hypothesis` does not eval anyway

Before this PR, `python2Packages.hypothesis` _did eval successfully_ with `allowUnsafe`. Hence the patch broke hypothesis on python 2.7, which is unfortunately necessary for some legacy applications (such as gimp2 plugins). Is it okay if I make a PR to revert this patch? 🥺 I know python2 is unsafe (and not evaluated by hydra) but it is still relied on by some old apps, unfortunately...
