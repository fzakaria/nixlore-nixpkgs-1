From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{labels,reviewers}: fix concurrency groups for nested workflows
Date: Fri, 13 Jun 2025 15:28:10 +0000
Message-ID: <416448.rc2145340180@nixpkgs.nixlore.dev>
In-Reply-To: <416448.rc2145325265@nixpkgs.nixlore.dev>
References: <416448@nixpkgs.nixlore.dev> <416448.rc2145325265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416448#discussion_r2145340180
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/README.md b/.github/workflows/README.md
> @@ -18,3 +18,25 @@ Some architectural notes about key decisions and concepts in our workflows:
> [...]
> +
> +- Sometimes, there is no `pull_request.number`. That's the case for `push` or `workflow_run` events. In this case, we add a fallback of `github.run_id`, to make sure that those run to completion in any case.
> +
> +- Of course, we run multiple workflows at the same time, so we add `github.workflow` to the key. Otherwise workflows would cancel each other.
> +
> +- There is a special case for reusable workflows called via `workflow_call` - they will have `github.workflow` set to their parent workflow's name. Thus, they would cancel each other. That's why we additionally hardcode the name of the workflow as well.
> +
> +This results in a key with the following semantics:

I'd like to keep the "we will *always* define it this way" to avoid copy&paste errors. I have removed too much copy&pasted code from other workflows in the past. I mean, it's natural - I mostly start by copying an existing workflow as well, when I write a new one. But if you don't know what every line does, you might just keep it...
