From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] deltachat-desktop: 1.46.8 -> 1.48.0
Date: Sun, 22 Dec 2024 11:47:05 +0000
Message-ID: <361532.c2558427837@nixpkgs.nixlore.dev>
In-Reply-To: <361532@nixpkgs.nixlore.dev>
References: <361532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361532#issuecomment-2558427837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361532`

---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- deltachat-cursed
- deltachat-cursed.dist
- deltachat-desktop
- deltachat-repl
- deltachat-rpc-server
- deltatouch
- kdeltachat
- libdeltachat
- python311Packages.deltachat
- python311Packages.deltachat-rpc-client
- python311Packages.deltachat-rpc-client.dist
- python311Packages.deltachat.dist
- python311Packages.deltachat2
- python311Packages.deltachat2.dist
- python312Packages.deltachat
- python312Packages.deltachat-rpc-client
- python312Packages.deltachat-rpc-client.dist
- python312Packages.deltachat.dist
- python312Packages.deltachat2
- python312Packages.deltachat2.dist

---
### `x86_64-darwin`

  :x: 17 packages failed to build:

- deltachat-cursed
- deltachat-cursed.dist
- deltachat-repl
- deltachat-rpc-server
- libdeltachat
- python311Packages.deltachat
- python311Packages.deltachat-rpc-client
- python311Packages.deltachat-rpc-client.dist
- python311Packages.deltachat.dist
- python311Packages.deltachat2
- python311Packages.deltachat2.dist
- python312Packages.deltachat
- python312Packages.deltachat-rpc-client
- python312Packages.deltachat-rpc-client.dist
- python312Packages.deltachat.dist
- python312Packages.deltachat2
- python312Packages.deltachat2.dist

---
### `aarch64-darwin`

  :white_check_mark: 17 packages built:

- deltachat-cursed
- deltachat-cursed.dist
- deltachat-repl
- deltachat-rpc-server
- libdeltachat
- python311Packages.deltachat
- python311Packages.deltachat-rpc-client
- python311Packages.deltachat-rpc-client.dist
- python311Packages.deltachat.dist
- python311Packages.deltachat2
- python311Packages.deltachat2.dist
- python312Packages.deltachat
- python312Packages.deltachat-rpc-client
- python312Packages.deltachat-rpc-client.dist
- python312Packages.deltachat.dist
- python312Packages.deltachat2
- python312Packages.deltachat2.dist

---

The x86_64-darwin failures seem to be a regression on release-24.11.

All packages fail with the same error:
```
       >   = note: Undefined symbols for architecture x86_64:
       >             "_SSLSetALPNProtocols", referenced from:
       >                 security_framework::secure_transport::SslContext::set_alpn_protocols::hba3d80c094988297 in deltachat_repl-99fbd58905e681af.deltachat_repl.ed32cff8658c0292-cgu.0.rcgu.o
       >             "_SSLSetSessionTicketsEnabled", referenced from:
       >                 security_framework::secure_transport::SslContext::set_session_tickets_enabled::h7f4e946e0d7368de in deltachat_repl-99fbd58905e681af.deltachat_repl.ed32cff8658c0292-cgu.0.rcgu.o
       >             "_SecTrustEvaluateWithError", referenced from:
       >                 security_framework::trust::SecTrust::evaluate_with_error::hedd3e97cfc1c6c07 in deltachat_repl-99fbd58905e681af.deltachat_repl.ed32cff8658c0292-cgu.0.rcgu.o
       >           ld: symbol(s) not found for architecture x86_64
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
