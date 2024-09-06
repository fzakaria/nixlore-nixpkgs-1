From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] langchain{-community,core,text-splitters}: update
Date: Fri, 06 Sep 2024 18:42:42 +0000
Message-ID: <340049.c2334624533@nixpkgs.nixlore.dev>
In-Reply-To: <340049@nixpkgs.nixlore.dev>
References: <340049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340049#issuecomment-2334624533
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have test failures:
```sh
       > FAILED tests/test_pregel.py::test_repeat_condition - AssertionError: assert [+ received] == [- snapshot]
       > FAILED tests/test_pregel.py::test_nested_graph_xray - AssertionError: assert [+ received] == [- snapshot]
```

These look like ~~implementation tests instead of true unit tests, so I would suggest disabling them~~ potential race conditions, fixed in langgraph 0.2.19. ~~Possibly also file a bug on the source repos.~~ Consider updating, please.

I also suggest merging #340036 into this and adding `langchain-core` to the update script. I'll go look at the langchain and langsmith release logs and see if we should add additional packages to the update script. (Done. Just adding langchain-core should be enough.)
