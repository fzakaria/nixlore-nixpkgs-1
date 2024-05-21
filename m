From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Tue, 21 May 2024 20:44:34 +0000
Message-ID: <312426.rc1608930838@nixpkgs.nixlore.dev>
In-Reply-To: <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1608930838
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  # --- FAIL: TestSelectComputeDisksOrderByCrtTmstpAsc (0.01s)
> +  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
> +
> +  checkFlags =
> +    let
> +      # Skip tests that require network access
> +      skippedTests = [
> +        "TestDeleteAwaitSuccess"

a lot of these tests pass for me on x86_64-linux

and the ones that fail, seems to be all caused by

```
sql packet preparation error: no such function: json_extract
```

if you are on darwin try adding `__darwinAllowLocalNetworking = true;`
