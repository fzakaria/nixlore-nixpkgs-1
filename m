From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `citrix_workspace`: only `citrix-setlog` is in PATH
Date: Tue, 04 Jun 2024 13:13:47 +0000
Message-ID: <315861.c2147506856@nixpkgs.nixlore.dev>
In-Reply-To: <315861@nixpkgs.nixlore.dev>
References: <315861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315861#issuecomment-2147506856
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working just fine:
```sh
$ ls -al $(nix-build --no-out-link '<nixpkgs>' -A citrix_workspace)/bin/
total 168
dr-xr-xr-x 1 root root   402 Jan  1  1970 .
dr-xr-xr-x 1 root root    22 Jan  1  1970 ..
-r-xr-xr-x 2 root root 20056 Jan  1  1970 citrix-setlog
lrwxrwxrwx 2 root root    35 Jan  1  1970 .citrix-setlog-wrapped -> ../opt/citrix-icaclient/util/setlog
-r-xr-xr-x 2 root root 20056 Jan  1  1970 configmgr
lrwxrwxrwx 2 root root    38 Jan  1  1970 .configmgr-wrapped -> ../opt/citrix-icaclient/util/configmgr
-r-xr-xr-x 2 root root 20056 Jan  1  1970 conncenter
lrwxrwxrwx 2 root root    39 Jan  1  1970 .conncenter-wrapped -> ../opt/citrix-icaclient/util/conncenter
-r-xr-xr-x 2 root root 20056 Jan  1  1970 ctx_rehash
lrwxrwxrwx 2 root root    39 Jan  1  1970 .ctx_rehash-wrapped -> ../opt/citrix-icaclient/util/ctx_rehash
-r-xr-xr-x 2 root root 20056 Jan  1  1970 selfservice
lrwxrwxrwx 2 root root    35 Jan  1  1970 .selfservice-wrapped -> ../opt/citrix-icaclient/selfservice
-r-xr-xr-x 2 root root 20056 Jan  1  1970 storebrowse
lrwxrwxrwx 2 root root    40 Jan  1  1970 .storebrowse-wrapped -> ../opt/citrix-icaclient/util/storebrowse
-r-xr-xr-x 2 root root 20056 Jan  1  1970 wfica
lrwxrwxrwx 2 root root    29 Jan  1  1970 .wfica-wrapped -> ../opt/citrix-icaclient/wfica
```
