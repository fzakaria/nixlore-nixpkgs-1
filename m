From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Tue, 19 Dec 2023 15:12:40 +0000
Message-ID: <273220.c1862955679@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1862955679
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a heated discussion, and many of the responses are so long and wordy I had to use GTP to summarize and make sense of them. As i see it, this is an overview of the explored problem space:

EDIT: Concerns were raise to me about the problematic use of LLMs. For this i apologize. All that follow is my own writing however.

## 1. Some maintainers want to be anonymous/forgotten:

a. Accommodating new maintainers who refuse to provide _any_ means of contact:
  * It is debatable whether such contributors may be considered "_maintainers_" at all, not being contactable nor being held accountable for the health of their packages
    * In this case, only a handle would be put in `maintainer-list.nix`, which anyone could claim to be theirs which we have no ability to verify
  * Consensus seems to be that we cannot accommodate such maintainers
    * Policy may be changed for this to count for new maintainers
    * Policy may be changed for this to count retroactively for all maintainers
  * At best we _can_ provide alternative channels for anonymous contributors to post patches to, for other non-anonymous contributors who are willing to adopt and submit them as PRs and perform the necessary revisions to get them merged
    * Example of this already in action: https://discourse.nixos.org/t/casual-nixpkgs-contributions/9607

b. Some maintainers may want to remove all means of contact from `maintainer-list.nix` after having contributed to nixpkgs.
  * They accept that traces will remain in the git history
  * To be consistent with case _1a_, I propose they too should be fully removed from `maintainer-list.nix`

c. Some maintainers may invoke the GDPR right to be forgotten after having contributed to nixpkgs.
  * This is not easily ignored considering the potential consequences.
  * This means fully scrubbing and rewriting the nixpkgs git history.
    * This is _very hard_ to accommodate, since force-pushing a revised git history will cause major problems for literally everyone.
  * Their contribution to nixpkgs are at least licensed under MIT and cannot be revoked after the fact.
    * Whether this license covers the `From:` field in each commit however is debatable. The GDPR is designed to overrule EULAs, meaning MIT is likely not a valid reason to ignore such requests
  * A RFC may be called for to explore the law and problem space, and codify such a procedure
  * To prevent such cases we may need to extend current policy to have maintainers declare a low intention and likelihood for this to be necessary, to be allowed to contribute to nixpkgs.

## 2. Some maintainers refuse to link a GitHub account, but are willing to provide other means of contact:
This prompted a heated discussion, boiling down to two and a half options:

a. Require a GitHub account
  * Makes it easier to determine if a maintainer is inactive
  * All infrastructure to support this is already in place
  * Subject to change should nixpkgs move to a different code forge.

b. Require _at least one_ means of contact
  * Meaning ticking at least one of these boxes
    * [ ] GitHub handle + id
    * [ ] Email address
    * [ ] Matrix handle
    * [ ] Discourse.nixos.org handle?
    * [ ] Other?
  * Require extra infrastructure work, in terms of automating contacting the maintainers in question and possibly validating their identity should they show up with a burner account on GitHub.
  * Makes determining inactivity difficult

c. Don't make a choice on policy and instead provide an alternative contribution channel as discussed in 1a
