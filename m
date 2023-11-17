From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewiredoes not correctly include dev output, thus rendering it unusable
Date: Fri, 17 Nov 2023 11:56:48 +0000
Message-ID: <268100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268100
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when including pipewire in buildInputs (I need its API), it provides the headers in <pipewire-0.3/pipewire/pipewire.h> instead of <pipewire/pipewire.h>

### Steps To Reproduce
Steps to reproduce the behavior:
1. install pipewire package
2. try to embed it in a C++ application like this --> header not found
`
#include <pipewire/pipewire.h>
`

### Expected behavior
pipewire headers should be accessible using <pipewire/pipewire.h> instead of the versioned import <pipewire-0.3/pipewire/pipewire.h>.

Temporary measures taken:
correct using CPATH in a shellHook
`export CPATH=${pipewire.dev}/include/pipewire-0.3/:${pipewire.dev}/include/spa-0.2/`

### Notify maintainers
@Kranzes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268100
