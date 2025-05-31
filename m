From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Sat, 31 May 2025 01:58:29 +0000
Message-ID: <343210.c2923973244@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2923973244
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will be happy to take over for the linux support in a separate pr.

I’m prioritizing Darwin because I want to make sure Darwin support is robust. I want to use Swift in the bootstrap, so it can’t break or be brittle. It also needs to be easy to update.

I have a Linux builder, but I haven’t tried building it recently because it needs to do a full bootstrap. Hopefully, it works without a lot of tweaking. I do know libdispatch builds (or at least does via cross-compilation). (It’s building right now.)

I’ll try to get a branch up this weekend, so people can look at it and play with it. There’s still a lot of work to do with how to handle Swift SDKs and making XCTest and Swift Testing work on Darwin. I also want to get Swift Build working, which requires a bunch of patching to make it like our SDK. (Swift Build potentially can replace xcbuild, which would be great.)
