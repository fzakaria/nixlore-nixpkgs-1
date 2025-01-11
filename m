From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only run if github.repository_owner is NixOS
Date: Sat, 11 Jan 2025 11:19:48 +0000
Message-ID: <360286.c2585207959@nixpkgs.nixlore.dev>
In-Reply-To: <360286@nixpkgs.nixlore.dev>
References: <360286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360286#issuecomment-2585207959
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or we should use `if: github.repository_owner == 'NixOS'`?

Let's use this instead. Multiple benefits:
- Consistency, because we use the same check already.
- We still get a failure if we rename the variables without adjusting the workflow file (see #372041 where some of those variables are going to be renamed)
- We avoid pinging codeowners in forks should somebody ever set up their own app / token.
