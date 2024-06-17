From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] odoo: fix odoo16; add odoo17
Date: Mon, 17 Jun 2024 12:25:45 +0000
Message-ID: <312060.c2173262326@nixpkgs.nixlore.dev>
In-Reply-To: <312060@nixpkgs.nixlore.dev>
References: <312060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312060#issuecomment-2173262326
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odoo (nixosTests.odoo) test fails with

```
server # [   30.340202] odoo-start[973]: 2024-06-17 12:24:56,053 973 ERROR odoo odoo.http: Exception during request handling.
server # [   30.341666] odoo-start[973]: Traceback (most recent call last):
server # [   30.342585] odoo-start[973]:   File "/nix/store/lp8xszwz00h3mfi7nnfx11as3nmsj0xd-odoo-17.0.20240610/lib/python3.10/site-packages/odoo/http.py", line 1748, in _serve_db
server # [   30.344536] odoo-start[973]:     return service_model.retrying(self._serve_ir_http, self.env)
server # [   30.345641] odoo-start[973]:   File "/nix/store/lp8xszwz00h3mfi7nnfx11as3nmsj0xd-odoo-17.0.20240610/lib/python3.10/site-packages/odoo/service/model.py", line 133, in retrying
server # [   30.347604] odoo-start[973]:     result = func()
server # [   30.349071] odoo-start[973]:   File "/nix/store/lp8xszwz00h3mfi7nnfx11as3nmsj0xd-odoo-17.0.20240610/lib/python3.10/site-packages/odoo/http.py", line 1760, in _serve_ir_http
server # [   30.351416] odoo-start[973]:     ir_http = self.registry['ir.http']
server # [   30.352399] odoo-start[973]:   File "/nix/store/lp8xszwz00h3mfi7nnfx11as3nmsj0xd-odoo-17.0.20240610/lib/python3.10/site-packages/odoo/modules/registry.py", line 213, in __getitem__
server # [   30.355061] odoo-start[973]:     return self.models[model_name]
server # [   30.355989] odoo-start[973]: KeyError: 'ir.http'
```
