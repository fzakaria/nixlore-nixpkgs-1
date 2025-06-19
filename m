From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Thu, 19 Jun 2025 11:27:04 +0000
Message-ID: <417959.r2942425985@nixpkgs.nixlore.dev>
In-Reply-To: <417959@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#pullrequestreview-2942425985
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream builds with `-tags netgo`, so should be done here (and cgo can then be disabled also).

```nix
CGO_ENABLED = 0;
tags = [ "netgo" ];
```

Also please add [versionCheckHook](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook), as the CLI can print that information.
