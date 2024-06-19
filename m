From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] odoo: fix odoo16; add odoo17
Date: Wed, 19 Jun 2024 15:50:01 +0000
Message-ID: <312060.c2179022231@nixpkgs.nixlore.dev>
In-Reply-To: <312060@nixpkgs.nixlore.dev>
References: <312060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312060#issuecomment-2179022231
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3. we can add a secretsFile that is merged at service start with the other
options, like a few modules do
2. we can have it optionally, but keep local db as default
1. not sure as we'd be automatically running migrations?

I'll run the tests then merge this pr, you can make a follow-up pr with
those changes.

Sirio Balmelli ***@***.***> schrieb am Mi., 19. Juni 2024,
17:43:

> Odoo (nixosTests.odoo) test fails with
>
> server # [   30.340202] odoo-start[973]: 2024-06-17 12:24:56,053 973 ERROR odoo odoo.http: Exception during request handling.
> server # [   30.341666] odoo-start[973]: Traceback (most recent call last):
> server # [   30.342585] odoo-start[973]:   File "/nix/store/lp8xszwz00h3mfi7nnfx11as3nmsj0xd-odoo-17.0.20240610/lib/python3.10/site-packages/odoo/http.py", line 1748, in _serve_db
> server # [   30.344536] odoo-start[973]:     return service_model.retrying(self._serve_ir_http, self.env)
> server # [   30.345641] odoo-start[973]:   File "/nix/store/lp8xszwz00h3mfi7nnfx11as3nmsj0xd-odoo-17.0.20240610/lib/python3.10/site-packages/odoo/service/model.py", line 133, in retrying
> server # [   30.347604] odoo-start[973]:     result = func()
> server # [   30.349071] odoo-start[973]:   File "/nix/store/lp8xszwz00h3mfi7nnfx11as3nmsj0xd-odoo-17.0.20240610/lib/python3.10/site-packages/odoo/http.py", line 1760, in _serve_ir_http
> server # [   30.351416] odoo-start[973]:     ir_http = self.registry['ir.http']
> server # [   30.352399] odoo-start[973]:   File "/nix/store/lp8xszwz00h3mfi7nnfx11as3nmsj0xd-odoo-17.0.20240610/lib/python3.10/site-packages/odoo/modules/registry.py", line 213, in __getitem__
> server # [   30.355061] odoo-start[973]:     return self.models[model_name]
> server # [   30.355989] odoo-start[973]: KeyError: 'ir.http'
>
> Thanks @mkg20001 <https://github.com/mkg20001>, pushed a fix for the test.
>
> I notice 2 issues with the odoo service module as-is:
>
>    1. Database initialization needed manually on a new db, as shown in
>    the fix for the test.
>    2. Assumes local postgres: no option to connect to an external db.
>    3. No option to pass a custom configuration path: any secrets (eg: db
>    secrets) need to be in the clear; passing a configuration path would allow
>    solutions such as sops-nix <https://github.com/Mic92/sops-nix>.
>
> I'm curious to hear your thoughts on the service module and where you see
> it evolving? If it matches what I'm working on I'd be happy to contribute
> something as a follow-up PR 😄
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/312060#issuecomment-2179009168>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AB3AO2NXOQT54CCUTFHUZ3LZIGRJZAVCNFSM6AAAAABHZBBBB2VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDCNZZGAYDSMJWHA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
