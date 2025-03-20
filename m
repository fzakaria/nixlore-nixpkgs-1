From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Thu, 20 Mar 2025 13:24:24 +0000
Message-ID: <355847.c2740450140@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2740450140
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just talked with @hsjobeki, who's interested in implementing the stat comparison. Here's some notes I took for that:

### Stat comparison

To do:
- Change the derivation in https://github.com/NixOS/nixpkgs/blob/master/ci/eval/compare/default.nix to output the stat diffs into $out/step-summary.md
  - Stats are in `${beforeResultDir}/stats.json` `${afterResultDir}/stats.json`

To test:
- Download an after `result` artifact from any PR (e.g. https://github.com/NixOS/nixpkgs/actions/runs/13968615281?pr=391547)
- In the same PR, "Process / Target Run ID", you can get to the eval for the base branch (e.g. https://github.com/NixOS/nixpkgs/actions/runs/13968404113)
- Download the same `result` thing there
- Create `changedpaths.json` containing just `[]`
- Run this in `./ci` to test locally:
  ```
  nix-build -A eval.compare --arg beforeResultDir ./before --arg afterResultDir ./after --arg touchedFilesJson ./changedpaths.json
  ```
- Make sure markdown gets rendered correctly

Keep in mind:
- eval summary is length-limited: https://github.com/NixOS/nixpkgs/pull/365366


Step summary will be visible here in practice: https://github.com/NixOS/nixpkgs/actions/runs/13968615281?pr=391547#summary-39105012609
