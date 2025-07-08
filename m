From: "Tanja-4732" <Tanja-4732@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-over: init at 4.4.6
Date: Tue, 08 Jul 2025 02:41:15 +0000
Message-ID: <416443.c3047168786@nixpkgs.nixlore.dev>
In-Reply-To: <416443@nixpkgs.nixlore.dev>
References: <416443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416443#issuecomment-3047168786
X-GitHub-Login: Tanja-4732
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ig I'll have to create a wrapper based on `pdf-over-gui/src/main/resources/scripts/pdf-over_linux.sh`:

```sh
#!/bin/sh
BASEDIR=`dirname $0`
GDK_BACKEND=x11,wayland exec $BASEDIR/jre/bin/java -cp "$BASEDIR/lib/*" at.asit.pdfover.gui.Main "$@"
```

maybe set that as the main executable (with a fixed shebang ofc)
