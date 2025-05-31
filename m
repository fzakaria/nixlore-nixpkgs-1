From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows: cancel running jobs on pull request updates
Date: Sat, 31 May 2025 08:07:47 +0000
Message-ID: <412608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412608
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can avoid running old jobs to completion, when pushing changes to a pull request. This is done via concurrency groups. We set them on the workflow level, with the following keys in the group name:
- `github.workflow` to only cancel / block the same workflow.
- `github.event_name` to avoid blocking between pull_request and pull_request_target.
- `github.head_ref` which is unique for a PR, but the same when changing it. This will cause PRs to cancel in progress jobs. Unset on pushes to master & co.
- `github.run_id` as fallback for push events. In this case, the run_id is unique for every push, thus *no* cancelling happens on the dev branches.

Previously proposed in #357990.

Note, that there is one long-standing issue with cancelling running jobs: https://github.com/orgs/community/discussions/13015. This means that you will get a notification email each time a run of one of your jobs is cancelled. For a push to a PR shortly after opening it, for example, you will get a bunch of notifications. I tried a variety of things to get rid of them - no chance. But, the good thing is, that those notifications have a clear pattern which can be filtered out automatically. So I have set up a filter in my email client to delete all mails which match this pattern:
- From contains `notifications@github.com`
- Subject contains `Run cancelled:`

I can't quantify it exacty, but I'm pretty sure we will save quite a bit of resources / parallel jobs with this change, so I think this is well worth it.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412608
base-commit: 93469ba1c5716bf269a8bddbfe40ca4b9f4ba443
