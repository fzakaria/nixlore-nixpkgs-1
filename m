From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automate approval badges update through GitHub action
Date: Sun, 08 Jun 2025 14:06:09 +0000
Message-ID: <307917.c2954097889@nixpkgs.nixlore.dev>
In-Reply-To: <307917@nixpkgs.nixlore.dev>
References: <307917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307917#issuecomment-2954097889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this and the challenge is in reacting to the "approved" event. This `pull_request_review` event runs in the same scope as `pull_request`, aka without permissions or secrets. Thus, it can't do any API writes. There is `pull_request_target`, but no such thing as a `pull_request_review_target` event, unfortunately.

It could be possible to run a no-op `pull_request_review` workflow and then trigger the actual labeling in a second `workflow_run` workflow. This would have all the secrets. The challenge for that, though, is to find the relevant PR number. One way is via artifact, for example as demonstrated here: https://blog.nimblepros.com/blogs/using-workflow-run-in-github-actions/
