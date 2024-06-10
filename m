From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.langchain-community: 0.2.1 -> 0.2.4
Date: Mon, 10 Jun 2024 14:43:58 +0000
Message-ID: <318786.c2158560877@nixpkgs.nixlore.dev>
In-Reply-To: <318786@nixpkgs.nixlore.dev>
References: <318786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318786#issuecomment-2158560877
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two `lanchain-core` tests fail in this fashion:
> 
> ```
> ...
>         trace_id = posts[0]["trace_id"]
>         last_dotted_order = None
>         parent_run_id = None
>         for name in ordered_names:
>             id_ = name_to_body[name]["id"]
>             parent_run_id_ = name_to_body[name]["parent_run_id"]
>             if parent_run_id_ is not None:
> >               assert parent_run_id == parent_run_id_
> E               AssertionError: assert '87d11955-4d8...-b1d49926f143' == '270bdab8-581...-cd45954d06bd'
> E                 
> E                 - 270bdab8-581b-41be-915c-cd45954d06bd
> E                 + 87d11955-4d8c-4a97-99d1-b1d49926f143
> 
> tests/unit_tests/runnables/test_tracing_interops.py:157: AssertionError
> ```
> 
> Should we skip them ?

I guess it is generating random UUID, maybe it would be better to skip those tests for now?
