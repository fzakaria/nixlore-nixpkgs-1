From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: cancel concurrent runs
Date: Fri, 13 Jun 2025 12:21:57 +0000
Message-ID: <414800.c2970224446@nixpkgs.nixlore.dev>
In-Reply-To: <414800@nixpkgs.nixlore.dev>
References: <414800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414800#issuecomment-2970224446
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, an idempotent backport action seems best. If the backport already happened - do nothing. Also, some failure cases I have observed were like "branch was created, put PR creation failed". In this case it would be great, if the later action could pick up where the earlier one left off and just create the PR for the existing branch.
