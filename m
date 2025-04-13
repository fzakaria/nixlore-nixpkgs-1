From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.httpx: unset SSL_CERT_FILE in hook
Date: Sun, 13 Apr 2025 06:36:20 +0000
Message-ID: <395400.c2799789475@nixpkgs.nixlore.dev>
In-Reply-To: <395400@nixpkgs.nixlore.dev>
References: <395400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395400#issuecomment-2799789475
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here's how it works, by my understanding.

The stdenv setup script (this gets run before every build) sets `SSL_CERT_FILE` if unset:

https://github.com/NixOS/nixpkgs/blob/10189aca67b6595de22c3b48f4fba3517694a353/pkgs/stdenv/generic/setup.sh#L1007-L1015

Afterwards, the `postHooks` are run: (where httpx's new setupHook will unset SSL_CERT_FILE again)

https://github.com/NixOS/nixpkgs/blob/10189aca67b6595de22c3b48f4fba3517694a353/pkgs/stdenv/generic/setup.sh#L1801-L1802

httpx only has a dependency on cacert via certifi, so it for some reason doesn't have the setup hook run. Meaning the linked PR has no effect for httpx or httpx dependents.
