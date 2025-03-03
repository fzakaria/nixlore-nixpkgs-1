From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Mon, 03 Mar 2025 02:36:48 +0000
Message-ID: <368427.c2693139028@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2693139028
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for working on this.

Secondly, It seems like Grayjay desktop v5 came out 3 days ago. Hopefully the last time it updates before this PR is able to be merged...

Finally, sync is broken for one reason or another. Here's what happens when I try to start sync from Android Grayjay. When I scan the QR code on Android and try to link, each time I select the button to perform the link, the desktop application spits out this error:
```
SyncSocketSession:PerformVersionCheck 3
Failed to run as responder: System.Exception: Invalid version
   at Grayjay.ClientServer.Sync.Internal.SyncSocketSession.PerformVersionCheck()
   at Grayjay.ClientServer.Sync.Internal.SyncSocketSession.HandshakeAsResponder()
   at Grayjay.ClientServer.Sync.Internal.SyncSocketSession.<StartAsResponder>b__34_0()
Session closed
```
The Android version I'm using is version 285.

I'm skeptical it has anything to do with the NixOS derivation. I tried running both the native Linux GrayJay and the Windows version under Wine and sync similarly doesn't really seem to work, just kind of doing nothing, though I don't see the same log output. Curious behavior to be sure.

Basic application usage is working great, though.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368427`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- grayjay
- nixpkgs-manual
