From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Thu, 30 Oct 2025 17:23:43 +0000
Message-ID: <420575.c3469161920@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-3469161920
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314
I've rewritten the PR to accurately describe the current implementation and to concisely describe the changes separately from the background info and proposal specifics.

@emilazy
I've been following and waiting for those related PRs closely. I agree we should wait until branch-off given the amount of `stdenv` churn and minor breakages caused recently. I'm hopeful that similar issues can be avoided by minimizing the changes included in this PR.

@ConnorBaker
Due to the aforementioned changes (like restricting the preserved meta fields), I've determined that the string-context check is likely unnecessary and potentially expensive addition to stdenv.  I'll confirm by comparing the closure tree between master and this PR. I think if string-context is leaking into `meta`, it should be checked or discarded in the existing `meta` checks.
