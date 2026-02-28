From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Sat, 28 Feb 2026 12:56:45 +0000
Message-ID: <375220.c3977132698@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3977132698
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since 360c76e8a5fcdbd86bbec6a6e4cd5a657e6dbcd9:
- add `postFetch` to delete `bin` directory with contents that may change
- reformat with latest `nixfmt`

Interdiff
```range-diff
1:  360c76e8a5fc ! 1:  36b1f952020a crc-reveng: init at 3.0.6
    @@ pkgs/by-name/cr/crc-reveng/package.nix (new)
     +
     +  src = fetchzip {
     +    url = "mirror://sourceforge/reveng/${finalAttrs.version}/reveng-${finalAttrs.version}.tar.gz";
    -+    hash = "sha256-+MysvtpynJ8cPzAL75TlrSvUfn34BsLBjLnZt9nXIbE=";
    ++    hash = "sha256-j/+snFczF0GP492ABvyn/ZIc1JNerD9KJqnfnGA1lak=";
     +  };
     +
    ++  # Upstream has modified versioned releases to replace prebuild binaries
    ++  # in the past. As we don’t care about the upstream builds, delete the `bin`
    ++  # directory so that changes there won’t affect the source hash.
    ++  # See: <https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3961416281>
    ++  postFetch = ''
    ++    rm bin
    ++  '';
    ++
     +  patches = [
     +    ./no_exe_extension_for_unix.patch
     +    ./do_not_hardcode_gcc_in_makefile.patch
    -+  ] ++ (if stdenv.hostPlatform.is64bit then [ ./configure_for_64_bit_system.patch ] else [ ]);
    ++  ]
    ++  ++ (if stdenv.hostPlatform.is64bit then [ ./configure_for_64_bit_system.patch ] else [ ]);
     +
     +  installPhase = ''
     +    install -D reveng -t $out/bin
```
