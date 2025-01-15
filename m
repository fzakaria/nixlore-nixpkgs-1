From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] openbsd: many new small packages
Date: Wed, 15 Jan 2025 09:47:40 +0000
Message-ID: <371699.c2592154386@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699#issuecomment-2592154386
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled a list to build from the git commit titles and got this
```
$ nix-build . \
    -A pkgsCross.x86_64-openbsd.openbsd.cap_mkdb \
    -A pkgsCross.x86_64-openbsd.openbsd.cmp \
    -A pkgsCross.x86_64-openbsd.openbsd.dev_mkdb \
    -A pkgsCross.x86_64-openbsd.openbsd.dhcpleasectl \
    -A pkgsCross.x86_64-openbsd.openbsd.dhcpleased \
    -A pkgsCross.x86_64-openbsd.openbsd.dmesg \
    -A pkgsCross.x86_64-openbsd.openbsd.getent \
    -A pkgsCross.x86_64-openbsd.openbsd.getty \
    -A pkgsCross.x86_64-openbsd.openbsd.id \
    -A pkgsCross.x86_64-openbsd.openbsd.ifconfig \
    -A pkgsCross.x86_64-openbsd.openbsd.kdump \
    -A pkgsCross.x86_64-openbsd.openbsd.ktrace \
    -A pkgsCross.x86_64-openbsd.openbsd.kvm_mkdb \
    -A pkgsCross.x86_64-openbsd.openbsd.libexecinfo \
    -A pkgsCross.x86_64-openbsd.openbsd.libkvm \
    -A pkgsCross.x86_64-openbsd.openbsd.login \
    -A pkgsCross.x86_64-openbsd.openbsd.login_passwd \
    -A pkgsCross.x86_64-openbsd.openbsd.mtree \
    -A pkgsCross.x86_64-openbsd.openbsd.newsyslog \
    -A pkgsCross.x86_64-openbsd.openbsd.pfctl \
    -A pkgsCross.x86_64-openbsd.openbsd.pkill \
    -A pkgsCross.x86_64-openbsd.openbsd.pwd_mkdb \
    -A pkgsCross.x86_64-openbsd.openbsd.route \
    -A pkgsCross.x86_64-openbsd.openbsd.sed \
    -A pkgsCross.x86_64-openbsd.openbsd.shutdown \
    -A pkgsCross.x86_64-openbsd.openbsd.slaacctl \
    -A pkgsCross.x86_64-openbsd.openbsd.slaacd \
    -A pkgsCross.x86_64-openbsd.openbsd.su \
    -A pkgsCross.x86_64-openbsd.openbsd.swapctl \
    -A pkgsCross.x86_64-openbsd.openbsd.sysctl \
    -A pkgsCross.x86_64-openbsd.openbsd.syslogd \
    -A pkgsCross.x86_64-openbsd.openbsd.top \
    -A pkgsCross.x86_64-openbsd.openbsd.ttyflags \
    -A pkgsCross.x86_64-openbsd.openbsd.vmstat \
    -A pkgsCross.x86_64-openbsd.unixtools
 
error:
       … while evaluating the 'name' attribute of a derivation

       … while evaluating a branch condition
         at /home/pbsds/repos/nixpkgs/prs/pr-371699-1736933593/lib/strings.nix:2664:3:
         2663|   # First detect the common case of already valid strings, to speed those up
         2664|   if stringLength string <= 207 && okRegex string != null
             |   ^
         2665|   then unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /home/pbsds/repos/nixpkgs/prs/pr-371699-1736933593/lib/strings.nix:2664:33:
         2663|   # First detect the common case of already valid strings, to speed those up
         2664|   if stringLength string <= 207 && okRegex string != null
             |                                 ^
         2665|   then unsafeDiscardStringContext string

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'mount' missing
       at /home/pbsds/repos/nixpkgs/prs/pr-371699-1736933593/pkgs/top-level/unixtools.nix:147:17:
          146|       freebsd = freebsd.mount;
          147|       openbsd = pkgs.openbsd.mount;
             |                 ^
          148|       # technically just targeting the darwin version; binlore already
```
