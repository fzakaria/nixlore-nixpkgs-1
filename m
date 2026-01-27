From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Tue, 27 Jan 2026 20:33:59 +0000
Message-ID: <410741.c3807405985@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3807405985
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This thread seems to have expanded its initial scope from AI-generated issues to general LLM contributions. IMHO, the scope should be expanded to determine how review time should be allocated toward general LLM contributions.

Although the reached consensus could be considered the general LLM policy for the entire NixOS ecosystem, individual projects are free to act differently.

---

AFAICT, the general FOSS consensus, including the NixOS ecosystem according to this thread, seems to be to ban LLM contributions, require strict LLM disclosures, or not have established any LLM policy yet.

Considering the sheer number of NixOS reviewers, it seems unreasonable to somewhat arbitrarily decide the LLM policy for the entire NixOS ecosystem. Instead, it would be better to conduct a transparent, real-world, and long-term experiment to empirically evaluate maintainer preferences regarding LLM contributions and the overall impact of these contributions.

For example, PRs and issues could be labeled by LLM-involvement tiers, enabling reviewers to filter contributions based on their LLM tolerance:

| Label       | Description                                                            |
|-------------|------------------------------------------------------------------------|
| `13.llm: 0` | Manual: The absence of LLMs would result in equal results and quality. |
| `13.llm: 1` | Syntactic: Includes non-negligible LLM content.                        |
| `13.llm: 2` | Semantic: LLM involved in design decisions or core logic.              |
| `13.llm: 3` | Unaudited: LLM output with little to no human verification.            |

The labels are designed to be independent of the quantity of LLM content and such that `13.llm: n` has less LLM involvement than `13.llm: n+1`.

After some sufficiently representative period, like 6, 12, 18, or 24 months, a survey like the following could be conducted, whose results should ideally be definitive enough to establish a long-term LLM policy:

1. Which LLM tiers do you actively choose to review? (Multiple choice)

   - [ ] `13.llm: 0`: Manual: The absence of LLMs would result in equal results and quality.
   - [ ] `13.llm: 1`: Syntactic: Includes non-negligible LLM content.
   - [ ] `13.llm: 2`: Semantic: LLM involved in design decisions or core logic.
   - [ ] `13.llm: 3`: Unaudited: LLM output with little to no human verification.

2. On a scale from 1 (bad) to 5 (good), how smooth is the review process for each LLM tier you review? (Single choice per tier)

   - `13.llm: 0`: [`N/A`, `1`, `2`, `3`, `4`, `5`]
   - `13.llm: 1`: [`N/A`, `1`, `2`, `3`, `4`, `5`]
   - `13.llm: 2`: [`N/A`, `1`, `2`, `3`, `4`, `5`]
   - `13.llm: 3`: [`N/A`, `1`, `2`, `3`, `4`, `5`]

3. On a scale from 1 (bad) to 5 (good), how confident are you in the long-term maintainability of merged PRs for each LLM tier you review? (Single choice per tier)

   - `13.llm: 0`: [`N/A`, `1`, `2`, `3`, `4`, `5`]
   - `13.llm: 1`: [`N/A`, `1`, `2`, `3`, `4`, `5`]
   - `13.llm: 2`: [`N/A`, `1`, `2`, `3`, `4`, `5`]
   - `13.llm: 3`: [`N/A`, `1`, `2`, `3`, `4`, `5`]

4. For each LLM tier you review, estimate whether it wastes or saves author and reviewer time compared to `13.llm: 0`. (Single choice per tier)

   - `13.llm: 1`: [`N/A`, `Major waste`, `Minor waste`, `Neutral`, `Minor saving`, `Major saving`]
   - `13.llm: 2`: [`N/A`, `Major waste`, `Minor waste`, `Neutral`, `Minor saving`, `Major saving`]
   - `13.llm: 3`: [`N/A`, `Major waste`, `Minor waste`, `Neutral`, `Minor saving`, `Major saving`]

5. Which LLM policies would you support in Nixpkgs? (Multiple choice)

   - [ ] No restrictions (No mandatory disclosures)
   - [ ] Strict disclosures
   - [ ] Ban substantial LLM contributions
   - [ ] Ban all LLM contributions

6. Which LLM policies would you support in the NixOS ecosystem? (Multiple choice)

   - [ ] No restrictions (No mandatory disclosures)
   - [ ] Strict disclosures
   - [ ] Ban substantial LLM contributions
   - [ ] Ban all LLM contributions

Unsure whether to include this survey in a yearly Nix Community Survey, restrict it to major NixOS contributors, or do both. Defining "major NixOS contributors" remains TBD.

Aside from the opinion-based survey, the LLM-involvement tier labels allow quantifying real-world LLM impact, such as:

- What is the distribution of PRs and issues across tiers?
- How many unique reviewers engage with each tier?
- How does a contributor's own submission tier correlate with the tiers they choose to interact with?
- What is the average duration until the first non-author response for each tier?
- What is the average comment volume for PRs and issues across tiers?
- What is the ratio of merged and abandoned contributions per tier?
- What is the average time-to-merge or time-to-resolution across tiers?
- What percentage of merged PRs from each tier are followed by a fix-up PR within 30 days?
- What is the ratio of recurring and one-off contributors for each tier?
- Do recurring contributors decrease LLM reliance over time?

Considering the NixOS ecosystem is among the most active, the results of this experiment might provide valuable insights for the entire industry.

Logistically, the `13.llm: n` labels could be automatically applied by adding something like the following checkboxes to the PR and issue templates, and having CI apply the appropriate label based on the marked checkbox:

> - LLM-involvement tier (select exactly one):
>   - [ ] `13.llm: 0`: Manual: The absence of LLMs would result in equal results and quality.
>   - [ ] `13.llm: 1`: Syntactic: Includes non-negligible LLM content.
>   - [ ] `13.llm: 2`: Semantic: LLM involved in design decisions or core logic.
>   - [ ] `13.llm: 3`: Unaudited: LLM output with little to no human verification.

To avoid uncategorized PRs and issues when none or multiple of the checkboxes are marked, they could default to the following label:

| Label        | Description                          |
|--------------|--------------------------------------|
| `13.llm: -1` | Unknown: LLM involvement is unknown. |

Alternatively, when multiple checkboxes are marked, CI could gracefully apply the highest selected tier. For example, if both the `13.llm: 1` and `13.llm: 2` labels are selected, the `13.llm: 2` label should be applied.

When introducing the `13.llm: n` labels, the `13.llm: -1` label should be applied to all open PRs and issues that have not yet been applied any `13.llm: n` label.

Considering the inherent LLM discrimination introduced by the `13.llm: n` labels, malicious or dishonest contributors might intentionally miscategorize their contributions towards `13.llm: 0` to potentially avoid being ignored by LLM skeptics. Unless it becomes obvious that a non-negligible amount of contributions are intentionally miscategorized, I suggest faithfully assuming contributors to be honest, before designing a LLM ban procedure.

Within reason, maintainers should be free to change the LLM-involvement tier label of PRs and issues.

On a side note, if this proposal is approved, I would be interested in helping make the LLM-involvement tier labels and accompanying survey become a reality.
