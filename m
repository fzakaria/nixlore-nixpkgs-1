From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bash-language-server: 5.4.0 -> 5.6.0, make reproducible
Date: Thu, 19 Jun 2025 12:53:32 +0000
Message-ID: <418130.c2988012738@nixpkgs.nixlore.dev>
In-Reply-To: <418130@nixpkgs.nixlore.dev>
References: <418130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418130#issuecomment-2988012738
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some stats about the different versions of this package:

## Package on master (5.4.0)

Size: 9.5M
Build time: 13s
Reproducible: no

## Package in the first commit of this PR (5.6.0 with minimal diff that just works)

Size: 120M (many unnecessary node modules)
Build time: 31s (fixupPhase does a lot of checks for unnecessary node modules)
Reproducible: no (pnpm generates node_modules/.modules.yaml which contains timestamps)

## Final package in this PR

Size: 7.4M
Build time: 12s
Reproducible: yes
