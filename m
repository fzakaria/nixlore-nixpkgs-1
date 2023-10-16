From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: syncat
Date: Mon, 16 Oct 2023 12:53:25 +0000
Message-ID: <261220.c1764423872@nixpkgs.nixlore.dev>
In-Reply-To: <261220@nixpkgs.nixlore.dev>
References: <261220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261220#issuecomment-1764423872
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I tried packaging this but I always get a problem with openssl not being found. I already set nativeBuildInputs to use pkg-config, buildInputs to openssl.
I tried this
```nix
  preBuild = ''
     export OPENSSL_DIR=${lib.getLib openssl}
  '';
```

```
  --- stdout
  cargo:rustc-cfg=const_fn
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_LIB_DIR
  X86_64_UNKNOWN_LINUX_GNU_OPENSSL_LIB_DIR unset
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR
  OPENSSL_LIB_DIR unset
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_INCLUDE_DIR
  X86_64_UNKNOWN_LINUX_GNU_OPENSSL_INCLUDE_DIR unset
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR
  OPENSSL_INCLUDE_DIR unset
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_DIR
  X86_64_UNKNOWN_LINUX_GNU_OPENSSL_DIR unset
  cargo:rerun-if-env-changed=OPENSSL_DIR
  OPENSSL_DIR = /nix/store/y2hmc1ypa5yw54jsizxbn9gjag0d468k-openssl-3.0.10

  --- stderr
  thread 'main' panicked at 'OpenSSL include directory does not exist:
```
maybe that gives someone some clue
