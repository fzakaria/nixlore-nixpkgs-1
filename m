From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: disable PCRE2 JIT SEAlloc to avoid crashes
Date: Fri, 03 Jul 2026 16:16:49 +0000
Message-ID: <384302.c4877958264@nixpkgs.nixlore.dev>
In-Reply-To: <384302@nixpkgs.nixlore.dev>
References: <384302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384302#issuecomment-4877958264
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still an issue?

Also cc @SuperSandro2000 , I do wonder if the answer is to not disable this on-demand when it causes problems, but to stop using this allocator at all and allow write-exec memory segments for affected services because that seems worse, provided it's still an issue.

(EDIT: to be clear, I checked that we still enable this, I just don't know about the stability guarantees of this allocator in pcre2).
