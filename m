From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix darwin install
Date: Tue, 24 Jun 2025 13:52:22 +0000
Message-ID: <417795.c3000593260@nixpkgs.nixlore.dev>
In-Reply-To: <417795@nixpkgs.nixlore.dev>
References: <417795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417795#issuecomment-3000593260
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
otool -L result/lib/python3.13/site-packages/mapscript/_mapscript.so
result/lib/python3.13/site-packages/mapscript/_mapscript.so:
	/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/libpython3.13.dylib (compatibility version 3.13.0, current version 3.13.0)
	@rpath/libmapserver.2.dylib (compatibility version 2.0.0, current version 8.4.0)
	/nix/store/5qi7j7hqbp157iygygys9pb36d8ik4i0-gettext-0.22.5/lib/libintl.8.dylib (compatibility version 13.0.0, current version 13.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.100.5)
```

Looks like some fix required around https://github.com/MapServer/MapServer/blob/e6eba841ae2c4fc92061ac11fa01c7595cbb492d/src/mapscript/python/CMakeLists.txt#L30
