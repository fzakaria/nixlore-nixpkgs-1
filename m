From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace-with-colors: init at 6.3-1
Date: Sun, 19 May 2024 09:00:48 +0000
Message-ID: <312762.c2119159907@nixpkgs.nixlore.dev>
In-Reply-To: <312762@nixpkgs.nixlore.dev>
References: <312762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312762#issuecomment-2119159907
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, generally I don't think it's a good idea to have variants of the same package in Nixpkgs with different patches applied.  It does bad things to the incentives to upstream, and it shifts maintenance burden from upstream to Nixpkgs (Where it's worse for us because of having to keep multiple variants working.  The pain this causes is not hypothetical — we used to have to try to keep some ancient OpenSSH patchset working, all the kernel variants can be a nightmare and new ones are disallowed).

I can see that this has been submitted upstream once in 2017, without much discussion.  I think trying to take it upstream again would probably be a better approach, at least unless it gets ignored repeatedly or there's a clear "no", and even then, I'm not sure this would be a good idea in Nixpkgs.
