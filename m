From: "Celibistrial" <Celibistrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbfc-linux: init at 0.1.15
Date: Wed, 10 Apr 2024 14:01:42 +0000
Message-ID: <296199.rc1559502582@nixpkgs.nixlore.dev>
In-Reply-To: <296199.rc1558080348@nixpkgs.nixlore.dev>
References: <296199@nixpkgs.nixlore.dev> <296199.rc1558080348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296199#discussion_r1559502582
X-GitHub-Login: Celibistrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +  ];
> +  configureFlags = [
> +    "--prefix=${placeholder "out"}"
> +    "--sysconfdir=${placeholder "out"}/etc"

Yes having the conf in `/etc/nbfc/nbfc.json` would make more sense but im not sure how to achieve that

If it is set to`"--sysconfdir=/etc"`(such that conf will be located at /etc/nbfc/nbfc.json) the package wont build as it cannot make the directory /etc/nbfc
```
❯ nix build
warning: Git tree '/data/dev/C/nbfc-linux' is dirty
error: builder for '/nix/store/dkdwwzgd6y2slqi7blmrfizb38fpcn4n-nbfc-linux.drv' failed with exit code 2;
       last 10 log lines:
       > sed -e 's|@BINDIR@|/nix/store/gi9j5j1vxwamdqbi34nmcrwgzfl3zfkm-nbfc-linux/bin|g' -e 's|@DATADIR@|/nix/store/gi9j5j1vxwamdqbi34nmcrwgzfl3zfkm-nbfc-linux/share|g' -e 's|@SYSCONFDIR@|/etc|g' -e 's|@RUNSTATEDIR@|/run|g' -e 's|@VERSION@|0.1.15|g' < completion/zsh/_nbfc_service.in > completion/zsh/_nbfc_service
       > installing
       > install flags: SHELL=/nix/store/226mxicx2n7hgdf2424vz5y526nlyly8-bash-5.2-p15/bin/bash install
       > install -Dm 755 src/nbfc_service  /nix/store/gi9j5j1vxwamdqbi34nmcrwgzfl3zfkm-nbfc-linux/bin/nbfc_service
       > install -Dm 755 src/ec_probe      /nix/store/gi9j5j1vxwamdqbi34nmcrwgzfl3zfkm-nbfc-linux/bin/ec_probe
       > install -Dm 755 src/nbfc          /nix/store/gi9j5j1vxwamdqbi34nmcrwgzfl3zfkm-nbfc-linux/bin/nbfc
       > # /usr/local/etc/nbfc
       > mkdir -p /etc/nbfc
       > mkdir: cannot create directory '/etc/nbfc': Permission denied
       > make: *** [Makefile:113: install-configs] Error 1
       For full logs, run 'nix log /nix/store/dkdwwzgd6y2slqi7blmrfizb38fpcn4n-nbfc-linux.drv'.
```
Relevant parts of Makefille.in
```
 111   │ install-configs:
 112   │     # /usr/local/etc/nbfc
 113   │     mkdir -p $(DESTDIR)$(sysconfdir)/nbfc
 114   │     
 115   │     # /usr/local/share/nbfc/configs
 116   │     mkdir -p $(DESTDIR)$(datadir)/nbfc/configs
 117   │     cp -r share/nbfc/configs/* $(DESTDIR)$(datadir)/nbfc/configs
```
Explicitly setting `"--sysconfdir=${placeholder "out"}/etc"` is redundant as even without specifying it config dir is still $out/etc/, however it might be better to keep it in case the Makefile changes in the future

nbfc.json only specifies which preset to load (located in $out/share/nbfc/configs), by default its in /etc/nbfc/nbfc.json , however we can explicitly specify another location
```
nbfc_service --config-file '/home/NixOS/.config/nbfc.json'"
```
and the contents of the json file would be something like
```
{"SelectedConfigId": "Asus Zenbook Flip UX360UAK"}
```
