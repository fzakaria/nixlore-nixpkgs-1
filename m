From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.odoo, odoo16, odoo17
Date: Tue, 06 May 2025 04:46:04 +0000
Message-ID: <404556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404556
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Run One of these
```shell
echo nixosTests.odoo{16,17,} | xargs -n1 nix build --print-out-paths -f "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-unstable.tar.gz"
# or with nix-output-monitor
echo nixosTests.odoo{16,17,} | xargs -n1 nom build --print-out-paths -f "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixos-unstable.tar.gz"
# or with local clone of nixpkgs in nixos-unstable branch
echo nixosTests.odoo{16,17,} | xargs -n1 nom build --print-out-paths -f .
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `nodes.server.system.build.toplevel':

       … while evaluating definitions from `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.server.warnings':

       … while evaluating definitions from `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `nodes.server.systemd.services.odoo.serviceConfig':

       … while evaluating definitions from `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source/nixos/modules/services/finance/odoo.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: sphinx-8.2.3 not supported for interpreter python3.10
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `nodes.server.system.build.toplevel':

       … while evaluating definitions from `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.server.warnings':

       … while evaluating definitions from `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `nodes.server.systemd.services.odoo.serviceConfig':

       … while evaluating definitions from `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source/nixos/modules/services/finance/odoo.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: sphinx-8.2.3 not supported for interpreter python3.10
error: builder for '/nix/store/bw656w9225kamkys8f064vsl7radz4rf-vm-test-run-odoo.drv' failed with exit code 1;
       last 50 log lines:
       > server # [   13.111979] postgresql-pre-start[881]: initdb: warning: enabling "trust" authentication for local connections
       > server # [   13.113628] postgresql-pre-start[881]: initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.
       > server # [   13.116350] postgresql-pre-start[881]: Success. You can now start the database server using:
       > server # [   13.119598] postgresql-pre-start[881]:     pg_ctl -D /var/lib/postgresql/16 -l logfile start
       > server # [   13.272607] postgres[941]: [941] LOG:  starting PostgreSQL 16.8 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 14.2.1 20250322, 64-bit
       > server # [   13.281270] postgres[941]: [941] LOG:  listening on IPv6 address "::1", port 5432
       > server # [   13.282609] postgres[941]: [941] LOG:  listening on IPv4 address "127.0.0.1", port 5432
       > server # [   13.297320] postgres[941]: [941] LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432"
       > server # [   13.328411] postgres[947]: [947] LOG:  database system was shut down at 2025-05-06 04:36:25 GMT
       > server # [   13.353909] postgres[941]: [941] LOG:  database system is ready to accept connections
       > server # [   13.697224] postgresql-post-start[970]: CREATE DATABASE
       > server # [   13.749720] postgresql-post-start[975]: CREATE ROLE
       > server # [   13.777898] postgresql-post-start[977]: ALTER ROLE
       > server # [   13.804095] postgresql-post-start[979]: ALTER DATABASE
       > server # [   13.813414] systemd[1]: Started PostgreSQL Server.
       > server # [   13.818935] systemd[1]: Starting odoo.service...
       > server # [   13.860355] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[982]: pre-start: auto-init
       > server # [   14.029491] dhcpcd[806]: eth0: leased 10.0.2.15 for 86400 seconds
       > server # [   14.031414] dhcpcd[806]: eth0: adding route to 10.0.2.0/24
       > server # [   14.032796] dhcpcd[806]: eth0: adding default route via 10.0.2.2
       > server # [   14.196702] systemd[1]: Started DHCP Client.
       > server # [   19.762293] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]: Traceback (most recent call last):
       > server # [   19.764636] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:   File "/nix/store/r0zv1a4fa19if16lmw4rfxp96rpp80j9-odoo-18.0.20250213/bin/.odoo-wrapped", line 6, in <module>
       > server # [   19.768966] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:     import odoo
       > server # [   19.770998] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:   File "/nix/store/r0zv1a4fa19if16lmw4rfxp96rpp80j9-odoo-18.0.20250213/lib/python3.12/site-packages/odoo/__init__.py", line 63, in <module>
       > server # [   19.775917] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:     from . import service
       > server # [   19.777988] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:   File "/nix/store/r0zv1a4fa19if16lmw4rfxp96rpp80j9-odoo-18.0.20250213/lib/python3.12/site-packages/odoo/service/__init__.py", line 5, in <module>
       > server # [   19.782162] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:     from . import model
       > server # [   19.784107] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:   File "/nix/store/r0zv1a4fa19if16lmw4rfxp96rpp80j9-odoo-18.0.20250213/lib/python3.12/site-packages/odoo/service/model.py", line 13, in <module>
       > server # [   19.787481] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:     from odoo.http import request
       > server # [   19.789626] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:   File "/nix/store/r0zv1a4fa19if16lmw4rfxp96rpp80j9-odoo-18.0.20250213/lib/python3.12/site-packages/odoo/http.py", line 281, in <module>
       > server # [   19.793118] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:     if parse_version(werkzeug.__version__) >= parse_version('2.0.2'):
       > server # [   19.796358] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]:                      ^^^^^^^^^^^^^^^^^^^^
       > server # [   19.800260] 9h6fssypy0w0fw1z9lp8h8fz3g3mm0j0-odoo-start-pre.sh[985]: AttributeError: module 'werkzeug' has no attribute '__version__'
       > server # [   19.933700] systemd[1]: odoo.service: Control process exited, code=exited, status=1/FAILURE
       > server # [   19.936478] systemd[1]: odoo.service: Failed with result 'exit-code'.
       > server # [   19.940048] systemd[1]: Failed to start odoo.service.
       > server # [   19.941538] systemd[1]: odoo.service: Consumed 1.772s CPU time, 102.4M memory peak.
       > server # [   19.945262] systemd[1]: Reached target Multi-User System.
       > server # [   19.946759] systemd[1]: Startup finished in 3.392s (kernel) + 16.552s (userspace) = 19.944s.
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 1, in <module>
       > !!!     server.wait_for_unit("odoo.service")
       > !!!
       > !!! RequestedAssertionFailed: unit "odoo.service" reached state "failed"
       > cleanup
       > kill machine (pid 11)
       > qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12)
       > kill vlan (pid 9)
       > (finished: cleanup, in 0.00 seconds)
       For full logs, run:
         nix log /nix/store/bw656w9225kamkys8f064vsl7radz4rf-vm-test-run-odoo.drv
```
### Additional context

related pr upstream https://github.com/odoo/odoo/pull/197261 for nixosTests.odoo (18)

we need to drop odoo15

odoo16, odoo17 needs unbreaking

also maybe this needs fixing https://github.com/NixOS/nixpkgs/issues/363387 so cc @Bert-Proesmans

assuming release deadline is 2025-05-23 we need to do this soon.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/s8b6phy15mzjvx56vjdd1rdd8hr07qw5-source`

### Notify maintainers

@mkg20001 @siriobalmelli

also @Bert-Proesmans

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404556
