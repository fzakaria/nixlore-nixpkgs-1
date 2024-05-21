From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Tue, 21 May 2024 11:50:22 +0000
Message-ID: <312426.rc1608186204@nixpkgs.nixlore.dev>
In-Reply-To: <312426.rc1606103135@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.rc1606103135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1608186204
X-GitHub-Login: kirillrdy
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

you can add 

```
  # -run and -skip accept regular expressions
  checkFlags = [
    "-skip=^TestSelectComputeDisksOrderByCrtTmstpAsc$"
  ];
```

just to skip failing tests

as per https://nixos.org/manual/nixpkgs/unstable/#sec-language-go
