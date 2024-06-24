From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 24 Jun 2024 14:52:21 +0000
Message-ID: <294504.c2186770764@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2186770764
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Note to myself to investigate: https://github.com/NixOS/nixpkgs/pull/322025#issuecomment-2186485384 mentions that we still have -dev references via CONFIGURE_ARGS in the default output here. This was not supposed to happen, IIRC.

In particular, in `bin/postgres` for CONFIGURE_ARGS and other recorded build information.

```
$ rg --binary -- -dev
bin/postgres: binary file matches (found "\0" byte around offset 7)
```

This is for `select pg_config()` and `select * from pg_config` (see `src/backend/utils/misc/pg_config.c`), and otherwise CONFIGURE_ARGS do not have any meaningful use case. Perhaps we can actually nuke the references in CONFIGURE_ARGS as the linked PR does? And also `# CPPFLAGS += -DVAL_`.
