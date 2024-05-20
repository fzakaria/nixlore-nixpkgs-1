From: "jonochang" <jonochang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Mon, 20 May 2024 12:15:44 +0000
Message-ID: <312426.rc1606703633@nixpkgs.nixlore.dev>
In-Reply-To: <312426.rc1606104860@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.rc1606104860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1606703633
X-GitHub-Login: jonochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  # Don't run checks because of the following failure in sandbox
> +  # --- FAIL: TestSelectComputeDisksOrderByCrtTmstpAsc (0.01s)
> +  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
> +  doCheck = false;
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = stackql;

fixed.
