From: "jonochang" <jonochang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Tue, 21 May 2024 11:35:28 +0000
Message-ID: <312426.rc1608168318@nixpkgs.nixlore.dev>
In-Reply-To: <312426.rc1606103135@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.rc1606103135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1608168318
X-GitHub-Login: jonochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildShortCommitSHA=${src.rev}"
> +    "-X github.com/stackql/stackql/internal/stackql/cmd.BuildDate=2024-05-15T07:51:52Z" # date of commit hash
> +    "-X stackql/internal/stackql/planbuilder.PlanCacheEnabled=true"
> +  ];
> +
> +  # Don't run checks because of the following failure in sandbox
> +  # --- FAIL: TestSelectComputeDisksOrderByCrtTmstpAsc (0.01s)
> +  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

testVersion is now passing.

```
Running phase: checkPhase
ok      github.com/stackql/stackql/internal/stackql/acid/binlog 0.341s
ok      github.com/stackql/stackql/internal/stackql/acid/txn_context    0.256s
ok      github.com/stackql/stackql/internal/stackql/astanalysis/selectmetadata  0.354s
ok      github.com/stackql/stackql/internal/stackql/datasource/sql_datasource   0.332s
ok      github.com/stackql/stackql/internal/stackql/datasource/sqltable 0.354s
--- FAIL: TestSelectComputeDisksOrderByCrtTmstpAsc (0.02s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
```

Some other tests pass, but the test that listens on a port fails as above.
