From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Mon, 13 Jan 2025 22:05:07 +0000
Message-ID: <367757.c2588319348@nixpkgs.nixlore.dev>
In-Reply-To: <367757@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#issuecomment-2588319348
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think automating the migration is not possible. For example the uncertainty of `"\b"` could mask the intention of the author. Should the `b` really be escaped or not? We uncovered multiple regexes like this that proved to be unsound due to this.

We need to remove all errors in the tree manually then enforce that no new ones are introduced with a CI check
