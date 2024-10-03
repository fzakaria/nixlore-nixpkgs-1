From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-cash: 4.3.1 -> 4.4.1
Date: Thu, 03 Oct 2024 05:13:56 +0000
Message-ID: <346047.c2390533136@nixpkgs.nixlore.dev>
In-Reply-To: <346047@nixpkgs.nixlore.dev>
References: <346047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346047#issuecomment-2390533136
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a warning about missing libsecp256k1. It seems that `preFixup` is not working correctly?

![image](https://github.com/user-attachments/assets/419a71fc-27b1-49f2-b534-1fb79b8af345)

Stdout:
```
[secp256k1] warning: libsecp256k1 library failed to load
[secp256k1] warning: loading from /nix/store/smd8vskf6l15jq2pzkw7ya1ywg722i4z-electron-cash-4.4.1/lib/python3.12/site-packages/electroncash/libsecp256k1.so.0 failed with: <class 'OSError'>
[secp256k1] warning: loading from libsecp256k1.so.0 failed with: <class 'OSError'>
[ecc] info: libsecp256k1 library not available, falling back to python-ecdsa. This means signing operations will be slower. Try running:

  $  contrib/make_secp

(You need to be running from the git sources for contrib/make_secp to be available)


zxing-cpp module missing. Please try installing it with: python3 -m pip install 'zxing-cpp>=2.2.0' --user
```
That absolute `so` path really does not exist.
