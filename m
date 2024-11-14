From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Thu, 14 Nov 2024 17:36:40 +0000
Message-ID: <352330.c2477031678@nixpkgs.nixlore.dev>
In-Reply-To: <352330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#issuecomment-2477031678
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ swaylock-plugin
Forked background plugin (pid = 4059197): swaybg -c '#ffffff'
sh: line 1: swaybg: command not found
```

it seems to have an implicit dependency on swaybg when the user doesn't supply their own config. this error isn't fatal -- it still unlocks okay -- but should probably provide `swaybg` at runtime to fix it. maybe `wrapProgram $out/bin/swaylock-plugin --suffix PATH : ${lib.getBin swaybg}`?
