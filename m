From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Mon, 16 Sep 2024 20:59:49 +0000
Message-ID: <337212.rc1761958379@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1761942754@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1761942754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1761958379
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  versionCheckProgramArg = "-version";
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) amazon-cloudwatch-agent;
> +    };

x86-64 Linux:

```shell
$ nix-build -A amazon-cloudwatch-agent.passthru.tests
/nix/store/8p5a3y56kxzdz5d2cq7vdzxgx78cz6ih-vm-test-run-amazon-cloudwatch-agent
```

AArch64 Darwin:

```shell
$ nix-build -A amazon-cloudwatch-agent.passthru.tests
# No output, as expected.
```

Time to wait another million years for OfBorg to run the Darwin checks.

Also going to move the release notes line to prevent merge conflicts.
