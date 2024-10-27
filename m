From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grilo-plugins: fix cross compilation, set strictDeps
Date: Sun, 27 Oct 2024 17:23:38 +0000
Message-ID: <345112.r2397596933@nixpkgs.nixlore.dev>
In-Reply-To: <345112@nixpkgs.nixlore.dev>
References: <345112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345112#pullrequestreview-2397596933
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not compile e.g. `pkgsCross.aarch64-multiplatform.grilo-plugins`

```
Waf: Leaving directory `/build/samba-4.20.4/bin/default'
Build failed
 -> task in 'HEIMDAL_HEIM_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMNTLM_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_HDB_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_NEGOEX_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_GKRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_K524_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KRB_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_K5E1_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KX509_ERR_ET' failed with exit status 1 (run with -v to display more information)
error: builder for '/nix/store/6r2305v4adivhqpssj9w8h2099r5lx6c-samba-aarch64-unknown-linux-gnu-4.20.4.drv' failed with exit code 1;
       last 10 log lines:
       >  -> task in 'HEIMDAL_HEIM_ERR_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMNTLM_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMDAL_HDB_ERR_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMDAL_NEGOEX_ERR_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMDAL_KRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMDAL_GKRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMDAL_K524_ERR_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMDAL_KRB_ERR_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMDAL_K5E1_ERR_ET' failed with exit status 1 (run with -v to display more information)
       >  -> task in 'HEIMDAL_KX509_ERR_ET' failed with exit status 1 (run with -v to display more information)
       For full logs, run 'nix log /nix/store/6r2305v4adivhqpssj9w8h2099r5lx6c-samba-aarch64-unknown-linux-gnu-4.20.4.drv'.
error: 1 dependencies of derivation '/nix/store/0r3ychpdbczwkzswm45gj6hmqjf05z9m-gvfs-aarch64-unknown-linux-gnu-1.54.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hklpmx4wzjgg35nm585jimpyiycml0is-gnome-online-accounts-aarch64-unknown-linux-gnu-3.50.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qgm85x6bggyz43bjmkigaghx8iplaghk-grilo-plugins-aarch64-unknown-linux-gnu-0.3.16.drv' failed to build
```
