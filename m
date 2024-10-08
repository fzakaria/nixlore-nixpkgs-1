From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 12:54:03 +0000
Message-ID: <346968.c2399768279@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2399768279
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I just saw your comment. I’ll test AOT on the binary 8.0 SDK and do the console test on the source-built 8.0 one.

This is what I’m building to test (with `Microsoft.NETCore.Native.Unix.targets` also patched in `patch-nupkgs.nix`). I’m currently building Qt WebEngine, so it’s queued to build after that to keep the load reasonable.

```shell
$ nix-build --log-format multiline . -A dotnetCorePackages.dotnet_8.sdk.tests.console -A dotnetCorePackages.sdk_8_0.tests.aot -A dotnetCorePackages.dotnet_9.sdk.tests.aot -A dotnetCorePackages.sdk_9_0.tests.aot --keep-going
```
