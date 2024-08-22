From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud adminPassFile
Date: Thu, 22 Aug 2024 11:20:16 +0000
Message-ID: <336415.c2304420033@nixpkgs.nixlore.dev>
In-Reply-To: <336415@nixpkgs.nixlore.dev>
References: <336415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336415#issuecomment-2304420033
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what you probably want to do is change how `installFlags` are handled; [currently these are simply concatenated with whitespace](https://github.com/NixOS/nixpkgs/blob/3cb00ae6cb29bf06dd5aade387a184b97a1adff9/nixos/modules/services/web-apps/nextcloud.nix#L943). Changing that to use `-adminpass=...` syntax instead ought to fix the issue.

eyeballing it (i have not tested this, nor do i intend to spend much time on this),

~~~diff
            installFlags = concatStringsSep " \\\n    "
-              (mapAttrsToList (k: v: "${k} ${toString v}") {
+              (mapAttrsToList (k: v: "${k}=${toString v}") {
              "--database" = ''"${c.dbtype}"'';
~~~

ought to be enough (I'm honestly not sure why these arguments are handled with this much abstraction on top, but I won't question it).
