From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: mitigate broken ASLR on >=2MB libraries
Date: Sat, 13 Sep 2025 01:50:21 +0000
Message-ID: <288073.c3287362709@nixpkgs.nixlore.dev>
In-Reply-To: <288073@nixpkgs.nixlore.dev>
References: <288073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288073#issuecomment-3287362709
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Princemachiavelli i dont have time to deal with this.  
it is still broken on i686 kernels even after patch but no one use NixOS on i686 systems and there is still 20-bit entropy on x86-64 systems anyway

https://www.openwall.com/lists/oss-security/2024/07/08/3

i use this workaround
```
  boot.kernel.sysctl = mkMerge [
    # increase ASLR entropy
    (if (pkgs.stdenv.hostPlatform.system == "x86_64-linux") then
      {
        "vm.mmap_rnd_bits" = 32;
        "vm.mmap_rnd_compat_bits" = 16;
      }
    else builtins.throw "unknown system")
  ];
```
