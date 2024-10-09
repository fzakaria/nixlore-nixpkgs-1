From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Mass pings be gone, code owners for all
Date: Wed, 09 Oct 2024 22:32:33 +0000
Message-ID: <347610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347610
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR effectively disables the native GitHub codeowners feature and enables the new alternate codeowners mechanism introduced in https://github.com/NixOS/nixpkgs/pull/336261, meaning that:
- Targeting the wrong branch won't trigger mass pings anymore, and if the wrong base branch is chosen, a [helpful comment](https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/28#issuecomment-2403617686) is posted telling you how to fix it, so no need to worry about the wrong base branch anymore! (though it might take some time for this to be propagated to non-master branches)
- We can now declare users without write access as code owners!

## Things done

- [x] Made sure that reviews wouldn't be rerequested: https://github.com/NixOS/nixpkgs/pull/347592
- <del>[ ]</del> Checked that it would do the right thing when the wrong base branch is used
  - It's hard to see that because we'd need somebody to wait for ~2 minutes without fixing the problem nor closing a PR, see https://github.com/NixOS/nixpkgs/pull/336261#issuecomment-2403383085
- [x] Checked that codeowners would be requested if enabled: https://github.com/NixOS/nixpkgs/pull/347354#event-14570645380 (that we could see this is a bit of a happy accident, see https://github.com/NixOS/nixpkgs/pull/347538)
- [x] Checked that codeowners problems get detected (https://github.com/NixOS/nixpkgs/pull/347348, https://github.com/NixOS/nixpkgs/pull/346858#issuecomment-2403064093)

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/347610
base-commit: 6422c786dd51f95f66bb2f2ba91798faf08b02ae
