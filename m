From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Labels" fails with NPE
Date: Tue, 17 Jun 2025 20:13:37 +0000
Message-ID: <417627.c2981705127@nixpkgs.nixlore.dev>
In-Reply-To: <417627@nixpkgs.nixlore.dev>
References: <417627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417627#issuecomment-2981705127
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting... so how do we want to deal with this?

I see 3 ways to count such approvals:
- Discard them entirely (filter)
- Treat every ghost as a different user (fallback to `{}`)
- Treat every ghost as the same user (fallback to `null`)

I think chances are high that if two ghost approvals make it into one PR, that it was actually the same user. So I guess treating all ghosts within a single PR as the same user might be the closest to what it should have been?
