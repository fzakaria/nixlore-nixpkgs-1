From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zitadel: 2.40.3 -> 2.42.10, build fixes and cleanup
Date: Mon, 05 Feb 2024 08:06:31 +0000
Message-ID: <277643.c1926420984@nixpkgs.nixlore.dev>
In-Reply-To: <277643@nixpkgs.nixlore.dev>
References: <277643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277643#issuecomment-1926420984
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying a few things for a while now, and I just can't seem to narrow down where the nondeterminism is coming from. The dependencies in `proto/buf.yaml` are supposed to be locked, and aside from that, I can't see anywhere else obvious that would being in some other network dependency during protobuf generation. Is anyone else aware of any prior art packaging a program that uses Buf in it's builds? I can't seem to wrap my head around this black box.

Failing this, I guess I could redo this derivation to just download the prebuilt binaries, instead of attempting to build from source. Not ideal, but it's a last resort if this Buf investigation goes nowhere.
