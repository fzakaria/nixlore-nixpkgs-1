From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight-qt: 5.0.1 -> 6.0.0
Date: Wed, 12 Jun 2024 17:04:50 +0000
Message-ID: <318940.rc1636819894@nixpkgs.nixlore.dev>
In-Reply-To: <318940.rc1634040596@nixpkgs.nixlore.dev>
References: <318940@nixpkgs.nixlore.dev> <318940.rc1634040596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318940#discussion_r1636819894
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moonlight-qt/darwin.diff b/pkgs/applications/misc/moonlight-qt/darwin.diff

moonlight-qt 6.0.0 add new `CONFIG+=disable-prebuilts` qmake flag, the patch is not needed anymore.

Use ` qmakeFlags = [ "CONFIG+=disable-prebuilts" ];` instead.

The flag will also prevent copying prebuilt Frameworks, so:

```
rm -r $out/Applications/Moonlight.app/Contents/Frameworks
```

in `postInstall` should be removed.
