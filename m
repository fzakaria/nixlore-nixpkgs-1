From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Fri, 03 May 2024 15:24:13 +0000
Message-ID: <298662.c2093238304@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-2093238304
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chvp : could you please implement the solution mentioned here?

https://github.com/ValveSoftware/steam-runtime/issues/667

This means:

Simply replacing 
`libfile="/run/current-system/sw/lib/libbeidpkcs11.so"`
with
`libfile="/run/current-system/sw/lib/opensc-pkcs11.so"`
in the eid-nssdb script 
Apparently there is a bug in /run/current-system/sw/lib/libbeidpkcs11.so that causes the crashloop of steam, nothing else. Replacing this library with opensc-pkcs11.so circumvents the whole issue, without having to remove PKCS support in libnss3.

This solution means there is no need to adapt the nixpkgs documentation regarding the use of "eid-nssdb add"
