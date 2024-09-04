From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prow: unstable-2020-04-01 -> 0-unstable-2024-08-27
Date: Wed, 04 Sep 2024 20:15:00 +0000
Message-ID: <339592.c2329890549@nixpkgs.nixlore.dev>
In-Reply-To: <339592@nixpkgs.nixlore.dev>
References: <339592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339592#issuecomment-2329890549
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @katexochen can you fix your commit, I don't think it likes the sign-off part. Other than that, it works.

I don't think the sign-off is the problem, the check is for changes from the original commits diff. I removed the `A ` from the beginning of the description during rebase, as that shouldn't be there and it was removed in another commit on master and the check noticed that change. It is also explicitly saying that it is only something to watch out for and not a blocker.

```diff
     -  meta = with lib; {
    --    description = "Kubernetes based CI/CD system";
    +-    description = "A Kubernetes based CI/CD system";
     +  nativeCheckInputs = [ git ];
     +
     +  meta = {
```

> Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'
