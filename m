From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libpcap: disable condition on PRIVATE to expose symbol; mullvad: fix darwin build
Date: Tue, 05 Nov 2024 13:02:32 +0000
Message-ID: <352747.c2457111038@nixpkgs.nixlore.dev>
In-Reply-To: <352747@nixpkgs.nixlore.dev>
References: <352747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352747#issuecomment-2457111038
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with how C symbols work: using `nm` I determined that `libpcap.dylib` built the `_pcap_set_want_pktap` symbol as a non-exported symbol (marked with lower case `t` by `nm`). After applying the patch, it became an exported symbol (marked with upper case `T`)

Though, I'm also curious which symbols the non-nixpkgs `libpcap` exports.

I'll look into it a bit more later.

https://github.com/mullvad/mullvadvpn-app/blob/main/talpid-core/src/split_tunnel/macos/generate-bindings.sh
https://github.com/mullvad/mullvadvpn-app/blob/main/talpid-core/src/split_tunnel/macos/include/bindings.h
^ This seems to set `PRIVATE` before `#include`-ing...
