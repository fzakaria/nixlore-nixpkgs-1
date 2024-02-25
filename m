From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Sun, 25 Feb 2024 03:42:41 +0000
Message-ID: <290684.c1962802055@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-1962802055
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CSSM message happens during this call:

https://github.com/dotnet/runtime/blob/79dd9bae9bb881eb716b608577c4cedc6c9cba72/src/native/libs/System.Security.Cryptography.Native.Apple/pal_x509_macos.c#L165

when importing `trustedroots/codesignctl.pem` from the dotnet sdk (or in various other places, presumably).

This is enough to stop it from happening:
```
  propagatedSandboxProfile = ''
    (allow file-read* (subpath "/private/var/db/mds/system"))
    (allow mach-lookup (global-name "com.apple.SecurityServer")
                       (global-name "com.apple.system.opendirectoryd.membership"))
  '';
```
However, adding `(global-name "com.apple.system.opendirectoryd.membership")` actually breaks swift compilation in the sandbox:
```
      <unknown>:0: error: unable to open output file '/var/folders/gv/h8ywq8n17qbbz2580q_xvxrh00009d/C/clang/ModuleCache/1RS2WDL635IPR/SwiftShims-3QEU35XW0SRF7.pcm': 'Operation not permitted'
      <unknown>:0: error: could not build Objective-C module 'SwiftShims'
```
Without it, it puts the module cache in `~/.cache/`.  With it, it uses `/var/folders`.
