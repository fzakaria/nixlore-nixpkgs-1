From: "jspiers" <jspiers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] joplin-desktop: fix unpacking on x86_64-darwin with 7zz
Date: Thu, 05 Dec 2024 21:25:39 +0000
Message-ID: <361912.c2521487153@nixpkgs.nixlore.dev>
In-Reply-To: <361912@nixpkgs.nixlore.dev>
References: <361912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361912#issuecomment-2521487153
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi thanks @wegank for looking at this so quickly. I'm pretty new to nix/nixpkgs and just figuring out the semantics, so I appreciate input from more experienced folks.
I tried your proposal on my `x86_64-darwin` system and it builds without error, so your solution seems ok to me. That said, I'm generally not a fan of using a `|| true` if it can be avoided. After studying the 7zz help files a bit, I found a way to specifically exclude the offending "dangerous link" from extraction, which allows 7zz to return a 0 exit code while still extracting the relevant files:

```
7zz x -x'!Joplin ${version}/Applications' $src
```

I pushed some edits for review.
Thanks.
