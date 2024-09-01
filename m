From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] (deprecated) stardrop: init at 1.2.1
Date: Sun, 01 Sep 2024 20:08:04 +0000
Message-ID: <338661.c2323481355@nixpkgs.nixlore.dev>
In-Reply-To: <338661@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661#issuecomment-2323481355
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without FHS, the application works, you can't run the game though. I suspect this is because the game is linked against FHS paths. 

```
❯ readelf -a Stardew\ Valley | grep "/" 

  OS/ABI:                            UNIX - GNU
      [Requesting program interpreter: /lib64/ld-linux-x86-64.so.2]
  Tag        Type                         Name/Value
 0x000000000000000f (RPATH)              Library rpath: [$ORIGIN/netcoredeps]
 ```

You can really patch the game, without the updates braking and stuff like that. Because of this, it cannot run in an non FHS environment without patching the game, which is not even in the slightest sense practical.
