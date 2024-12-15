From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma + Microsoft Edge: install site as app - fails to launch "Could not find the program"
Date: Sun, 15 Dec 2024 19:10:04 +0000
Message-ID: <356815.c2544007822@nixpkgs.nixlore.dev>
In-Reply-To: <356815@nixpkgs.nixlore.dev>
References: <356815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356815#issuecomment-2544007822
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ralphpig I just tried this, and it still does not seem to work. From the menu it does not start. When I copy arguments from the menu item and run from terminal like this:

```bash
$ microsoft-edge-stable '--profile-directory=Profile 1' \
  --app-id=bbdeiblfgdokhlblpgeaokenkfknecgl --app-url=https://xxx.xyz/
```

It shows "Opening in existing browser session." and nothing happens.

But 
```bash
$ microsoft-edge '--profile-directory=Profile 1' \
  --app-id=bbdeiblfgdokhlblpgeaokenkfknecgl --app-url=https://xxx.xyz/
```

(notice `-stable` removed) actually launches the app.

I also tried to use regular invocation (e.g. no exec), same result:
```
(writeShellScriptBin "microsoft-edge-stable" ''
    ${pkgs.microsoft-edge}/bin/microsoft-edge $@
    '')
```
