From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Thu, 19 Jun 2025 12:04:05 +0000
Message-ID: <417959.c2987846089@nixpkgs.nixlore.dev>
In-Reply-To: <417959@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#issuecomment-2987846089
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Implementing the `versionCheckHook` sadly results in the error `$HOME is not defined`.

Ah, one of those funny programs that just assumes things.

Anyway, can be worked around with something like:
```nix
  preVersionCheck = ''
    export HOME=$(mktemp -d)
  '';
  versionCheckKeepEnvironment = [ "HOME" ];
```
