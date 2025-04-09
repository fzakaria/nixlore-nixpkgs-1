From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: pass correct -B prefix
Date: Wed, 09 Apr 2025 10:43:34 +0000
Message-ID: <395000.c2789234895@nixpkgs.nixlore.dev>
In-Reply-To: <395000@nixpkgs.nixlore.dev>
References: <395000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395000#issuecomment-2789234895
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR fixes the issue by correcting `-B@bintools@/bin/` to `-B@bintools@/bin/@targetPrefix@`. Because the original option could still be useful in other situations I'm not keeping into account (such as gcc) I suggest keeping both.

I don't _think_ we'd ever want the original one — bintools is AIUI always prefixed when cross compiling, and when not, targetPrefix is empty.
