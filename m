From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic: bump electron version
Date: Tue, 22 Apr 2025 10:59:46 +0000
Message-ID: <400790.c2820956577@nixpkgs.nixlore.dev>
In-Reply-To: <400790@nixpkgs.nixlore.dev>
References: <400790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400790#issuecomment-2820956577
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a semi-related cleanup, you could also use the more correct headers for rebuilding the native deps

```patch
-    # taken from https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific
-    mkdir -p $HOME/.node-gyp/${nodejs.version}
-    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
-    export npm_config_nodedir=${nodejs}
+    export npm_config_nodedir=${electron.headers}
```
(I'm not sure what the first few lines actually achieved, it seemed to work without it)
