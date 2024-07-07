From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 07 Jul 2024 11:41:10 +0000
Message-ID: <294504.c2212419673@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2212419673
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we still have -dev references via CONFIGURE_ARGS in the default output here.

First of all, I added a `disallowedRequisites = zlib.dev` to the `out` and `lib` outputs to catch this case.

> This is for `select pg_config()` and `select * from pg_config` (see `src/backend/utils/misc/pg_config.c`), and otherwise CONFIGURE_ARGS do not have any meaningful use case. Perhaps we can actually nuke the references in CONFIGURE_ARGS as the linked PR does? And also `# CPPFLAGS += -DVAL_`.

My thoughts about this:
- We **need** to remove those references from the `pg_config` system information view. There's no way around that, if we want to reduce closure size.
- If possible, it would be great if we could keep those references in the `pg_config` binary, which resides in the `-dev` output anyway.

The only way I found to achieve both is to just empty the `pg_config` view with a patch entirely. It will just return nothing now. That's not too bad, because 90% of it's contents would be nuked path references anyway, so quite useless. This feels like a cleaner approach overall: We can't provide a useful `pg_config` view, so let's not provide any output at all.

This also made me realize that the postgres binary contains some more references to the `-dev` output, not only via the `pg_config` view. Thus, I adjusted the comment for the `remove-references-to` accordingly.

I left this change as a fixup commit in 02e2ecd481ef03727ba4c105147627cd137227d3 for you to have a look at. @Ma27 @tie WDYT about this approach?
