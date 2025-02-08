From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: don't create dangling symlink
Date: Sat, 08 Feb 2025 18:58:19 +0000
Message-ID: <380404.c2645903620@nixpkgs.nixlore.dev>
In-Reply-To: <380404@nixpkgs.nixlore.dev>
References: <380404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380404#issuecomment-2645903620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While running nixpkgs-review on this, I get:

```
       > ERROR: noBrokenSymlinks: the symlink /nix/store/6ivxkxp95xfmgyihwvcmf7zjmghd386i-gap-4.14.0/share/gap/tst/mockpkg/Makefile.gappkg points to a missing target /nix/store/6ivxkxp95xfmgyihwvcmf7zjmghd386i-gap-4.14.0/share/gap/etc/Makefile.gappkg
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/07h7qkpkwpfmqcayyn9rki60m3hd577h-gap-4.14.0.drv'.
```

as well as the failures for `giac`, but I see you already have a PR open for those.
