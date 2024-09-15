From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.lang*: update
Date: Sun, 15 Sep 2024 02:24:26 +0000
Message-ID: <341921.r2305266887@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921#pullrequestreview-2305266887
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Problems I can see with the build:
1. langgraph-checkpoint-1.0.9 now fails testing (`test_serde_jsonplus`). You may need to disable the test as flaky.
2. langchain-text-splitters-0.3.0 needs dependency `httpx`. Fails at the check import phase.
3. langchain_chroma-0.1.2 needs to be updated to 0.1.4 (0.1.2 doesn't work with core 0.3.0)

Building may uncover additional issues after these changes.
