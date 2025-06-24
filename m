From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unrar: licensing issue on redistribution
Date: Tue, 24 Jun 2025 11:11:58 +0000
Message-ID: <419272.c2999904073@nixpkgs.nixlore.dev>
In-Reply-To: <419272@nixpkgs.nixlore.dev>
References: <419272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419272#issuecomment-2999904073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## More questions

1. Do we have to remove all unrar packages if we accidentally add a package violating the license?
2. Do we have to declare acceptance of the license to use the software, like in hydra?

## My email

Thank you again for your timely responses—they’ve been extremely helpful. I still have a couple more questions to clarify our understanding and ensure we address all concerns fully.

Suppose a popular archiving application internally incorporates UnRAR code in a way that violates the license (e.g., using it to implement compression rather than just extraction). Imagine it gets added to Nixpkgs without rigorous review, is subsequently built by Hydra, and distributed. Once this improper inclusion is discovered, our best option would be to promptly remove the package from Nixpkgs source to stop generating new builds, and with some efforts we can probably remove all previous builds from our caching server (s3), but there is no precedent in this regard.

However, the UnRAR license states:

> "If you don’t agree with terms of the license you must remove UnRAR files from your storage devices and cease to use the utility."

This implies we must not only remove the offending package, but also **all** builds of UnRAR and any others embedding UnRAR internally. Practically, this is unmanageable for us. How would you recommend we explain or approach this situation in compliance with the license?

Another nuance is that once we mark a package as redistributable, it may also be used within our CI system (Hydra) as a build tool, if other packages reference it. That means we might be using it internally, even if not distributing it ourselves. In that context, are we considered to have “accepted” the license simply by not violating it, even if we cannot formally declare acceptance?
I apologize for my repeated questioning—I want to ensure we iron out all related compliance issues now so that we won’t need to revisit them endlessly. I also hope the outcome of this discussion could benefit other developers and Linux distribution maintainers.

Best regards,
Aleksana

## Their reply

Hello Aleksana,

Thank you for your thoughtful follow-up questions — we appreciate your attention to compliance and your efforts to ensure clarity for the broader open-source packaging and distribution ecosystem.
### 1. On Accidental License Violations and Retrospective Removal

You're correct that the UnRAR license states:

> "If you don’t agree with terms of the license you must remove UnRAR files from your storage devices and cease to use the utility."

This clause is meant to cover **intentional use of UnRAR without accepting the license** — particularly relevant in individual or organizational use cases where users are aware of the license but do not agree to it.

However, in the scenario you described — where a third-party package misuses UnRAR code (e.g., for compression) without detection and is later removed — the **intent of the UnRAR license is not to impose punitive, retroactive enforcement** in such edge cases, particularly where:

- The violation **was unintentional**.

- **Immediate remediation** (removal from Nixpkgs and cache) is pursued in good faith once discovered.

- The original UnRAR binaries or sources you distribute remain **unaltered and separately licensed**.

In other words, while complete retroactive purging of all build artifacts is ideal, we recognize that it may not always be technically or practically feasible in large, automated ecosystems.

The core expectation is that **known violations are not perpetuated**, not that you erase all traces of misuse beyond reason.


We recommend:

- Removing any offending builds from your distribution systems when possible.

- Documenting the corrective steps taken for internal and public transparency.

- Reaffirming license acceptance for future builds of UnRAR and packages that reference it.

This approach aligns with the spirit of the license, which is focused on preventing abuse of UnRAR code (e.g., using it to create competing RAR compressors) rather than enforcing strict liability for accidental downstream misuse.
### 2. On Use in CI Systems and Implicit License Acceptance

Regarding use within CI/build systems like Hydra: yes, **using UnRAR as a tool in your build environment (e.g., for extraction)** — even if not explicitly declared as “accepted” — **is considered implicit acceptance of the license**, provided the license terms are not violated.

Formal “click-through” or user prompts are not required.

The license assumes that **if you're using UnRAR, you're doing so under the terms provided** — whether manually or via automation. In practical terms:

- **Using UnRAR to extract files during CI builds** is permitted, and this does not require separate legal declarations.

- You are considered to have accepted the license **as long as you respect its limitations** (e.g., not using it for compression, not modifying and misrepresenting the source, etc.).

### Final Thoughts

We understand that automated build systems and distributed packaging environments introduce complex dynamics.

Our goal is to **enable responsible redistribution and usage of UnRAR**, not to create undue legal or technical burdens for community maintainers who act in good faith.

Your questions are valuable and help improve understanding across the open-source world.


Please feel free to quote this response in your community discussions or documentation.


We're always happy to provide further clarification if needed.

Kind Regards,
Louise Cusworth
WinRAR Sales & Support Team
