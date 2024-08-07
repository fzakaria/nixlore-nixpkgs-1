From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: added zenity to dependencies
Date: Wed, 07 Aug 2024 08:42:51 +0000
Message-ID: <332917.c2272942359@nixpkgs.nixlore.dev>
In-Reply-To: <332917@nixpkgs.nixlore.dev>
References: <332917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332917#issuecomment-2272942359
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you did this in review?

I can't add code suggestions because github does not allow me to comment on the makeWrapper line. it would be something like this:

```
makeWrapper ${jdk}/bin/java $out/bin/mindustry \
  ${lib.optionalString stdenv.isLinux "--set PATH ${lib.makeBinPath [zenity]}"} \
  ...
```

I do not advise patching the call because it all ends up in a zip (jar files are zipped) so the reference could get compressed and nix would miss it.
