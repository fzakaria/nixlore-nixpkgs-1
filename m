From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.langchain* and langgraph* fail to build with versioning failures
Date: Fri, 01 Nov 2024 20:21:17 +0000
Message-ID: <352974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352974
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build, for example, python312Packages.langchain-open
2. Observe it fails at the imports check

Discovered as part of #351868

### Root cause

TL;dr PR #345326 tried to version elements of langchain and langgraph equal to their underlying "core" packages; this broke builds for anything using langchain or langgraph. In other words: langchain-ai's release strategy means we need to download an build each subpackage independently, even if that requires downloading (mostly) the same source over and over. 

1. The langchain packages are built in a monorepo and [released](https://github.com/langchain-ai/langchain/releases) independently, with most of them living in the core langchain codebase. 
2. The version numbers for each package aren't aligned with the core codebase.
3. The existing derivations all try to download the same `langchain-core` codebase then build the appropriate extension. (See, e.g. [langchain-community@47](https://github.com/NixOS/nixpkgs/blob/2b2a8530a8c6461205e0a2c7b839d5c7502454c1/pkgs/development/python-modules/langchain-community/default.nix#L47) 
4. `langchain-core` can have a significantly different version number than the package being built. This leads to incorrect version numbers being assigned during automated updates; and then leads to failures at the dependency-check stage. (See e.g. [langchain-openai@31](https://github.com/NixOS/nixpkgs/blob/2b2a8530a8c6461205e0a2c7b839d5c7502454c1/pkgs/development/python-modules/langchain-openai/default.nix#L31)

So, while you would think that downloading one source package and building all the components from it would make sense, the reality is that we need to download and version each package individually to keep up the per-package version specifiers correct.

### Notify maintainers

@drupol 
@sarahec 
@natsukium
@mweinelt for thoughts on managing as a monorepo with varying lifetimes

I'll submit the appropriate PR(s).

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352974
