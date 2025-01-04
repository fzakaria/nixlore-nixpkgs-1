From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.dnsperf`
Date: Sat, 04 Jan 2025 15:35:31 +0000
Message-ID: <370498.c2571335555@nixpkgs.nixlore.dev>
In-Reply-To: <370498@nixpkgs.nixlore.dev>
References: <370498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370498#issuecomment-2571335555
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from what i can tell[^1] (not sure if this is the *best* way of sussing things out), `_GNU_SOURCE` isn't being set anywhere, it's the lack of `_POSIX_C_SOURCE` that's the problem...and i'm not sure what the reasonable value to set it to is 

[^1]: regular `dnsperf`:

      ```
      $ nix-shell -A dnsperf
      [nix-shell:~/Downloads/nixpkgs]$ unpackPhase
      [nix-shell:~/Downloads/nixpkgs]$ cd source
      [nix-shell:~/Downloads/nixpkgs/source]$ $preConfigurePhases
      [nix-shell:~/Downloads/nixpkgs/source]$ configurePhase
      [nix-shell:~/Downloads/nixpkgs/source]$ echo | gcc -dM -E - | grep -i gnu
      #define __gnu_linux__ 1
      #define __GNUC__ 14
      #define __GNUC_WIDE_EXECUTION_CHARSET_NAME "UTF-32LE"
      #define __GNUC_EXECUTION_CHARSET_NAME "UTF-8"
      #define __GNUC_PATCHLEVEL__ 1
      #define __GNUC_STDC_INLINE__ 1
      #define __GNUC_MINOR__ 2
       
      [nix-shell:~/Downloads/nixpkgs/source]$ echo | gcc -dM -E - | grep -i posix
      ```

      `pkgsStatic.dnsperf`:

      ```
      $ nix-shell -A pkgsStatic.dnsperf
      [nix-shell:~/Downloads/nixpkgs]$ unpackPhase
      [nix-shell:~/Downloads/nixpkgs]$ cd source
      [nix-shell:~/Downloads/nixpkgs/source]$ $preConfigurePhases
      [nix-shell:~/Downloads/nixpkgs/source]$ configurePhase
      [nix-shell:~/Downloads/nixpkgs/source]$ echo | x86_64-unknown-linux-musl-gcc -dM -E - | grep -i gnu
      #define __GNUC__ 14
      #define __GNUC_WIDE_EXECUTION_CHARSET_NAME "UTF-32LE"
      #define __GNUC_EXECUTION_CHARSET_NAME "UTF-8"
      #define __GNUC_PATCHLEVEL__ 1
      #define __GNUC_STDC_INLINE__ 1
      #define __GNUC_MINOR__ 2
       
      [nix-shell:~/Downloads/nixpkgs/source]$ echo | x86_64-unknown-linux-musl-gcc -dM -E - | grep -i posix
      ```
