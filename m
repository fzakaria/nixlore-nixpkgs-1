From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Fri, 13 Jun 2025 11:08:16 +0000
Message-ID: <415259.c2969995404@nixpkgs.nixlore.dev>
In-Reply-To: <415259@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#issuecomment-2969995404
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one thing that happens: External or first-time contributors (only saw it for the latter, not sure, yet) can't run those `pull_request_review` workflows unless someone approves the workflow to run. Example: https://github.com/NixOS/nixpkgs/actions/runs/15632302375.

This only affects the labeling, and only after a review submission. On creation of the PR and force push, the labels (including approvals) will still be added, but not for reviews - until those workflows are approved. This affects all contributors, even committers, posting a review on those PRs - whether this needs approval or not is about the PR creator.

I'm not sure, yet, whether a one-time approval is enough or whether that needs to be repeated after a force push.

Whose PRs are affected depends on this setting in Actions / General:

![2025-06-13T13:00:35,506782913+02:00](https://github.com/user-attachments/assets/0f76d4c6-4229-43fa-a804-23d7c9a9a65e)

@infinisil could you clarify what this is set to for nixpkgs?
