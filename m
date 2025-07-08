From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Tue, 08 Jul 2025 11:40:56 +0000
Message-ID: <422975.c3048554855@nixpkgs.nixlore.dev>
In-Reply-To: <422975@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#issuecomment-3048554855
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we store `fetcherVersion` in $out (if greater than `1`) so that we can apply logic in config hook for different fetcher versions

Great idea, much better than having to duplicate the fetcher version and doing something like this:
```nix
nativeBuildInputs = [
  (pnpm_10.configHook { fetcherVersion = 2; })
];

# or this:
PNPM_FETCHER_VERSION = 2;
```
