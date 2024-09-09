From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-branchless
Date: Mon, 09 Sep 2024 20:12:25 +0000
Message-ID: <338971.c2338997177@nixpkgs.nixlore.dev>
In-Reply-To: <338971@nixpkgs.nixlore.dev>
References: <338971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338971#issuecomment-2338997177
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the link, it seems that `test_amend` is still failing though (see [arxanas/git-branchless#1322 (comment)](https://github.com/arxanas/git-branchless/pull/1322#issuecomment-2132410167) for context)

You are unfortunately correct, building the latest `master` branch still gives these failing tests with Git 2.46:

```
       > failures:
       >     test_amend_merge
       >     test_amend_undo
       >     test_amend_undo_detached_head
       >     test_amend_with_children
       >     test_amend_with_working_copy
```

Edit: never mind, it's again the issue of darwin git using my system locale (German), which is completely oblivious to any environment variables I set :')
