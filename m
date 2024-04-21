From: "ajamtli" <ajamtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/qemu-vm: add option to specify security model to use for a shared directory
Date: Sun, 21 Apr 2024 17:36:17 +0000
Message-ID: <287821.c2068144070@nixpkgs.nixlore.dev>
In-Reply-To: <287821@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821#issuecomment-2068144070
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After some digging I figured out the Nix build sandbox is [disabling](https://github.com/NixOS/nix/blob/8c4c2156bd786156a57219e78aa14a363ca8f041/src/libstore/unix/build/local-derivation-goal.cc#L1682) extended attributes as a security measure. So, changing the default to `mapped-xattr` is ok as long as all directories that are part of the NixOS testing instrumentation are set explicitely to `none`. It shouldn't matter anyway, as those are short-lived files that only exist while the test is running.

Great work figuring that one out! Thanks a lot for your help!
