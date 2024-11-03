From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Sun, 03 Nov 2024 07:29:11 +0000
Message-ID: <348025.r2411788233@nixpkgs.nixlore.dev>
In-Reply-To: <348025@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#pullrequestreview-2411788233
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

OK now I reviewed the PR with the intention of actually perhaps merging it, so I noticed a few more details with which I'm not satisfied. I must say that most of the rephrasing is pretty good, but I feel like this PR tries under the hood to give the `testers.testVersion` and `versionCheckHook` a similar position, and I don't agree with this direction.

Earlier I suggested putting a 2x2 comparison matrix of pros and cons of `testers.testVersion` and `versionCheckHook`. I don't think it is required, because it is more important to give readers the bottom line that (agreeably) states that `versionCheckHook` fits most typical cases, but never the less I'll write here the 2x2 comparison matrix in order to perhaps convince slightly more the author of the PR:

| ****                                                                                                                   | `versionCheckHook`                                                                                                                                                             | `testers.testVersion`                                                                                                                                                                     |
|------------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Special customization**                                                                                              | The hook doesn't provide many ways to control it, other then with attributes document to control it.                                                                           | Can access all features of Nix and Nixpkgs, like generating multiple version test derivations from a list of strings, and accessing programs / tools not part of the derivation's inputs. |
| **Environment**                                                                                                        | Uses `env --ignore-environment --chdir=/` to run the executables in a pure environment as possible, but there is no way to change this behavior.                               | Executed in an identical environment of a consumer, with independently of the environment the executable was built at.                                                                    |
| **Requires rebuild?**                                                                                                  | Yes                                                                                                                                                                            | No                                                                                                                                                                                        |
| **Overhead?**                                                                                                          | Negligible                                                                                                                                                                     | Zero                                                                                                                                                                                      |
| **content-addressed derivations compatible**                                                                           | Can be problematic (TODO: Explain why - I don't understand this part)                                                                                                          | TODO: Should be OK, explain why.                                                                                                                                                          |
| **Being run by @ofborg?**                                                                                              | Yes, as it is part of building a package.                                                                                                                                      | Yes, for directly changed packages, but for dependent packages you'd `@ofborg build`, you'd have to remember to also build the dependent package's `.tests` derivations.                  |
| **Being run by `nixpkgs-review`?**                                                                                     | Yes, as it is part of building a package.                                                                                                                                      | No, but see [this nixpkgs-review PR](https://github.com/Mic92/nixpkgs-review/pull/397).                                                                                                   |
| **What happens when package `A` depending on `B` is all of a sudden builds but does not work due to a change in `B`?** | You will notice a breakage as soon you attempt to build the package - will happen at your next system upgrade etc, and when someone runs a `nixpkgs-review` when changing `B`. | No one will notice the breakage until you will attempt to use the package on your system, because practically no one runs `passthru.tests` regularly.                                     |
| **How likely will you notice a breakage?**                                                                             | Impossible not to notice.                                                                                                                                                      | Very possible, especially if the package is not well maintained and not often used.                                                                                                       |


P.S:

I'd change the commit title of the last commit to:

```
versionCheckHook.section.md: compare with testers.testVersion
```

So it will not span over 2 lines..
