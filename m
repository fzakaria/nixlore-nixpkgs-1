From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Odoo does not start - Internal Server Error
Date: Tue, 13 Feb 2024 14:27:43 +0000
Message-ID: <288570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288570
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When enabling odoo, it just does not work. I am using odoo from unstable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nixos config
```nix
  services.postgresql.package = pkgs.postgresql_15;
  # odo
  nixpkgs.config.permittedInsecurePackages = [
    "qtwebkit-5.212.0-alpha4"  # needed for odoo
  ];
  services.odoo = {
    enable = true;
    package = pkgs.odoo; 
  };
```
2. build nixos and go to localhost:

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

![image](https://github.com/NixOS/nixpkgs/assets/4255480/7fefc016-d4d6-4766-a0e4-50f2f86bf87a)

`journalctl -u odoo` outputs
```
Feb 13 15:14:15  odoo-start[332844]: 2024-02-13 14:14:15,350 332844 ERROR ? odoo.modules.loading: Database odoo not initialized, you can force it with `-i base`
Feb 13 15:14:15  odoo-start[332844]: 2024-02-13 14:14:15,351 332844 INFO ? odoo.modules.registry: Registry loaded in 0.013s
Feb 13 15:14:15  odoo-start[332844]: 2024-02-13 14:14:15,352 332844 ERROR odoo odoo.http: Exception during request handling.
Feb 13 15:14:15  odoo-start[332844]: Traceback (most recent call last):
Feb 13 15:14:15  odoo-start[332844]:   File "/nix/store/ggnjc5zwliypcbnmk5ia5481xg13x02i-odoo-16.0.20231024/lib/python3.10/site-packages/odoo/http.py", line 1589, in _serve_db
Feb 13 15:14:15  odoo-start[332844]:     return service_model.retrying(self._serve_ir_http, self.env)
Feb 13 15:14:15  odoo-start[332844]:   File "/nix/store/ggnjc5zwliypcbnmk5ia5481xg13x02i-odoo-16.0.20231024/lib/python3.10/site-packages/odoo/service/model.py", line 133, in retrying
Feb 13 15:14:15  odoo-start[332844]:     result = func()
Feb 13 15:14:15  odoo-start[332844]:   File "/nix/store/ggnjc5zwliypcbnmk5ia5481xg13x02i-odoo-16.0.20231024/lib/python3.10/site-packages/odoo/http.py", line 1601, in _serve_ir_http
Feb 13 15:14:15  odoo-start[332844]:     ir_http = self.registry['ir.http']
Feb 13 15:14:15  odoo-start[332844]:   File "/nix/store/ggnjc5zwliypcbnmk5ia5481xg13x02i-odoo-16.0.20231024/lib/python3.10/site-packages/odoo/modules/registry.py", line 190, in __geti>
Feb 13 15:14:15  odoo-start[332844]:     return self.models[model_name]
Feb 13 15:14:15  odoo-start[332844]: KeyError: 'ir.http'
Feb 13 15:14:15  odoo-start[332844]: During handling of the above exception, another exception occurred:
Feb 13 15:14:15  odoo-start[332844]: Traceback (most recent call last):
Feb 13 15:14:15  odoo-start[332844]:   File "/nix/store/ggnjc5zwliypcbnmk5ia5481xg13x02i-odoo-16.0.20231024/lib/python3.10/site-packages/odoo/http.py", line 2003, in __call__
Feb 13 15:14:15  odoo-start[332844]:     response = request._serve_db()
Feb 13 15:14:15  odoo-start[332844]:   File "/nix/store/ggnjc5zwliypcbnmk5ia5481xg13x02i-odoo-16.0.20231024/lib/python3.10/site-packages/odoo/http.py", line 1593, in _serve_db
Feb 13 15:14:15  odoo-start[332844]:     exc.error_response = self.registry['ir.http']._handle_error(exc)
```

`journalctl -u postgresql` outputs
```
Feb 13 15:04:37  postgres[332815]: [332815] LOG:  checkpoint starting: time
Feb 13 15:06:13  postgres[332815]: [332815] LOG:  checkpoint complete: wrote 968 buffers (5.9%); 0 WAL file(s) added, 0 removed, 0 recycled; write=96.625 s, sync=0.036 s, total=96.696>
Feb 13 15:14:38  postgres[332815]: [332815] LOG:  checkpoint starting: time
Feb 13 15:14:39  postgres[341649]: [341649] ERROR:  relation "ir_module_module" does not exist at character 53
Feb 13 15:14:39  postgres[341649]: [341649] STATEMENT:
Feb 13 15:14:39  postgres[341649]:                     SELECT latest_version
Feb 13 15:14:39  postgres[341649]:                     FROM ir_module_module
Feb 13 15:14:39  postgres[341649]:                      WHERE name='base'
```
### Notify maintainers
@mkg20001

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288570
