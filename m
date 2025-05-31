From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: cancel running jobs on pull request updates
Date: Sat, 31 May 2025 13:49:33 +0000
Message-ID: <412608.c2925213973@nixpkgs.nixlore.dev>
In-Reply-To: <412608@nixpkgs.nixlore.dev>
References: <412608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412608#issuecomment-2925213973
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cherry-pick workflow failing in this PR against master is a little odd.

Yeah, that's expected right now, but will go away with #412068. The reason is that the workflow file itself is changed and thus run as `pull_request` event. This is a good thing, because it allows testing changes to the workflow in the respective PR. The current feedback mechanism is still the error, though. With the review approach, this workflow will not fail. It won't post reviews, either, because those steps are only run for `pull_request_target`. But it will upload the markdown to the step summary, so everything up to the markdown generation can be tested in a regular PR without going back to a fork.
