From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: elaborate properly with non-matching system / config / parsed args
Date: Sun, 03 Nov 2024 16:40:30 +0000
Message-ID: <351608.c2453490642@nixpkgs.nixlore.dev>
In-Reply-To: <351608@nixpkgs.nixlore.dev>
References: <351608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351608#issuecomment-2453490642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added some tests to show the bad and fixed behavior. Before these changes, the tests fail like this:

```
% nix-instantiate --eval --strict lib/tests/systems.nix
[
  { expected = "i686"; name = "test_elaborate_config_over_parsed"; result = "x86-64"; }
  { expected = "i686-linux"; name = "test_elaborate_config_over_system"; result = "x86_64-linux"; }
  { expected = "i686"; name = "test_elaborate_system_over_parsed"; result = "x86-64"; }
]
```

The result is self-conflicting elaborated systems, which leads to problems downstream.

After, the tests pass.
