From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prl-tools: init Rosetta support
Date: Thu, 05 Sep 2024 00:22:36 +0000
Message-ID: <334661.c2330366561@nixpkgs.nixlore.dev>
In-Reply-To: <334661@nixpkgs.nixlore.dev>
References: <334661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334661#issuecomment-2330366561
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ which prlbinfmtconfig
/run/current-system/sw/bin/prlbinfmtconfig

$ systemctl status systemd-binfmt.service
● systemd-binfmt.service - Set Up Additional Binary Formats
     Loaded: loaded (/etc/systemd/system/systemd-binfmt.service; enabled; preset: enabled)
    Drop-In: /nix/store/0s6br8hvlzj1sw20b8kpn275bcnixarv-system-units/systemd-binfmt.service.d
             └─overrides.conf
     Active: active (exited) since Wed 2024-09-04 20:07:33 EDT; 13min ago
       Docs: man:systemd-binfmt.service(8)
             man:binfmt.d(5)
             https://docs.kernel.org/admin-guide/binfmt-misc.html
             https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
   Main PID: 1029 (code=exited, status=0/SUCCESS)
        CPU: 5ms

Sep 04 20:07:33 nixos systemd[1]: Starting Set Up Additional Binary Formats...
Sep 04 20:07:33 nixos systemd[1]: Finished Set Up Additional Binary Formats.

$ mkdir hello

$ cd hello

$ go mod init example/hello
go: creating new go.mod: module example/hello

$ cat > hello.go
package main

import "fmt"

func main() {
    fmt.Println("Hello, World!")
}

$ env GOOS=linux GOARCH=amd64 go build .

$ file hello
hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, Go BuildID=4McYDYWEIoCI_B7x3__H/c6RdewIXKVlG0LeT1juO/Ac63xo5ZUCOrafc1E1ol/_dkgvBldgqf_wg3oBjjf, with debug_info, not stripped

$ ./hello
Hello, World!

$
```

This works for me, when I include the Nix config above.
