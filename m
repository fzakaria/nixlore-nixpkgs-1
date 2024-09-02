From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.3.15 -> 0.3.16
Date: Mon, 02 Sep 2024 11:00:16 +0000
Message-ID: <338034.c2324446274@nixpkgs.nixlore.dev>
In-Reply-To: <338034@nixpkgs.nixlore.dev>
References: <338034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338034#issuecomment-2324446274
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vm tests seems to be failing after this upgrade:

```sh
machine # [   92.009426] open-webui[832]: Error: No config file 'alembic.ini' found, or file has no '[alembic]' section
machine # [  118.516493] open-webui[832]: ╭───────────────────── Traceback (most recent call last) ──────────────────────╮
machine # [  118.519347] open-webui[832]: │ /nix/store/0lm7f2nwnjn2r9ckl4q4xhkd2dy0l1r9-python3.12-sqlalchemy-2.0.32/lib │
machine # [  118.519966] open-webui[832]: │ /python3.12/site-packages/sqlalchemy/engine/base.py:1967 in                  │
machine # [  118.521690] open-webui[832]: │ _exec_single_context                                                         │
machine # [  118.523443] open-webui[832]: │                                                                              │
machine # [  118.523996] open-webui[832]: │   1964 │   │   │   │   │   │   │   evt_handled = True                        │
machine # [  118.525764] open-webui[832]: │   1965 │   │   │   │   │   │   │   break                                     │
machine # [  118.526512] open-webui[832]: │   1966 │   │   │   │   if not evt_handled:                                   │
machine # [  118.528153] open-webui[832]: │ ❱ 1967 │   │   │   │   │   self.dialect.do_execute(                          │
machine # [  118.528816] open-webui[832]: │   1968 │   │   │   │   │   │   cursor, str_statement, effective_parameters,  │
machine # [  118.530490] open-webui[832]: │   1969 │   │   │   │   │   )                                                 │
machine # [  118.531153] open-webui[832]: │   1970                                                                       │
machine # [  118.531681] open-webui[832]: │                                                                              │
```
