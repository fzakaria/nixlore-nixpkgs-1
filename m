From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 04:37:24 +0000
Message-ID: <289108.c1947744782@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947744782
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still need to check that the package works on every update. If something changed that will break it - you'll know at that point. But if there's only churn, things will continue working and you'll avoid needing to refresh the patches. By using very specific, big patches you're signing up current maintainers to deal the churn even when not needed.

On the other hand, you're not preventing unexpected changes outside of your patch file from breaking the build - you'd have to validate the whole file for that.

If you want more correctness, a better solution for that would be to add automatic tests (even querying the API without any model).
