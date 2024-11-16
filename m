From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 16 Nov 2024 11:31:49 +0000
Message-ID: <353158.c2480530525@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2480530525
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has just been an [announcement on the PostgreSQL hackers mailing list](https://www.postgresql.org/message-id/flat/cd54868c-3162-41f9-bba6-16e6b1449ff3%40postgresql.org) that an out-of-cycle release is scheduled for next week.

This will also be done for the otherwise-EOL v12 major.

There are two reasons for this:
- One is, that one of the CVE fixes broke `ALTER USER ... SET ROLE ...`. This in itself is a regression, but not security critical.
- ABI incompatibilities between minor versions, which means that all extensions have to be rebuilt against the new minor release. This is entirely irrelevant for us, because we rebuild anyway.

Given that we have already removed v12, the last minor that we had in tree for v12 will not be the most up2date. I don't see that as critical, though, because all the known CVE's had been fixed with that last update before removal, so we are still in a good state.

TLDR: That's just for the record, proceed as planned.
