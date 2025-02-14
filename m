From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: 17.2 -> 17.3
Date: Fri, 14 Feb 2025 13:18:53 +0000
Message-ID: <382032.c2659320755@nixpkgs.nixlore.dev>
In-Reply-To: <382032@nixpkgs.nixlore.dev>
References: <382032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382032#issuecomment-2659320755
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest PostgreSQL minor releases fix a CVE: https://www.postgresql.org/support/security/CVE-2025-1094/

Unfortunately, the fix for this caused a regression and thus a new set of minor releases is scheduled for next week: https://www.postgresql.org/about/news/out-of-cycle-release-scheduled-for-february-20-2025-3016/

I think we should wait with updating.

According to announcement the CVE is only relevant when:

> [...] [server_encoding](https://www.postgresql.org/docs/current/runtime-config-preset.html#GUC-SERVER-ENCODING) is one of EUC_TW or MULE_INTERNAL.

This is rather unlikely to be the case.
