From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] amazon-ssm-agent: 3.3.1957.0 -> 3.3.2299.0
Date: Fri, 02 May 2025 21:28:29 +0000
Message-ID: <402792.c2848150849@nixpkgs.nixlore.dev>
In-Reply-To: <402792@nixpkgs.nixlore.dev>
References: <402792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402792#issuecomment-2848150849
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 402792`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- amazon-ssm-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- amazon-ssm-agent

---

I get the linux failure repeatedly, it's a failing test:
```
Info: Checking disk for registration info
Infof: No registration info found for ec2 instance, attempting registration
Info: Generating registration keypair
Info: Checking write access before registering
Errorf: failed to register identity: unable to save registration information. failed to store instance info in vault. failed to create vault folder. failed to >
Try running as sudo/administrator.
Infof: sleeping for 0.26666666666666666 minutes before retrying registration
Info: Sending signal to stop registrar
Info: Stopping registrar
WithContext: [[Registrar]]Debug: initializing registrar
Errorf: malformed identity
WithContext: [[Registrar]]Debug: initializing registrar
Debug: identity does not leverage auto-registration
Info: Starting registrar module
Info: Sending signal to stop registrar
Info: Stopping registrar
Info: Registrar is already stopped
Errorf: identity register panic: runtime error: invalid memory address or nil pointer dereference
Errorf: Stacktrace:
goroutine 43 [running]:
runtime/debug.Stack()
        runtime/debug/stack.go:26 +0x5e
github.com/aws/amazon-ssm-agent/core/app/registrar.(*RetryableRegistrar).RegisterWithRetry.func2.1()
        github.com/aws/amazon-ssm-agent/core/app/registrar/registrar.go:111 +0xf2
panic({0x94ac20?, 0xf532f0?})
        runtime/panic.go:791 +0x132
github.com/aws/amazon-ssm-agent/core/app/registrar.(*RetryableRegistrar).RegisterWithRetry.func2()
        github.com/aws/amazon-ssm-agent/core/app/registrar/registrar.go:123 +0xdc
created by github.com/aws/amazon-ssm-agent/core/app/registrar.(*RetryableRegistrar).RegisterWithRetry in goroutine 40
        github.com/aws/amazon-ssm-agent/core/app/registrar/registrar.go:107 +0x28f

Errorf: failed to register identity: mocked error
[... long remaining log output ...]
```
