From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kabeljau (on Darwin)
Date: Sat, 21 Sep 2024 21:09:17 +0000
Message-ID: <343346.c2365321182@nixpkgs.nixlore.dev>
In-Reply-To: <343346@nixpkgs.nixlore.dev>
References: <343346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343346#issuecomment-2365321182
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the relevant bit of the log:

```sh
2024-09-20 20:22:59.851 .inkscape-wrapped[91057:2519730] +[NSXPCSharedListener endpointForReply:withListenerName:replyErrorCode:]: an error occurred while attempting to obtain endpoint for listener 'ClientCallsAuxiliary': Connection interrupted
/private/tmp/nix-build-kabeljau-1.2.0.drv-0/just-wdz7Um/build: line 21: 91057 Trace/BPT trap: 5       inkscape -o ./build/usr/share/icons/hicolor/$icon_width"x"$icon_width/apps/kabeljau.png -C -w $icon_width -h $icon_width --export-png-color-mode=RGBA_8 icons/hicolor/32x32/kabeljau.svg
```

`Trace/BPT Trap 5` means Inkscape crashed. 

Unfortunately, this winds up hanging `nixpkgs-review` that's used after a change. I have a patch on hold while we clear these blockages (the patch unblocks 100+ packages on Darwin).

Ii might work if inkscape was launched into a writable temp directory.
