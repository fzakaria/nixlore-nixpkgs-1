From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open/read local data from file/application (26)
Date: Sat, 23 Nov 2024 08:23:39 +0000
Message-ID: <358271.c2495397797@nixpkgs.nixlore.dev>
In-Reply-To: <358271@nixpkgs.nixlore.dev>
References: <358271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358271#issuecomment-2495397797
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lat bit of the trace
```
… while calling the 'import' builtin
         at «nix-internal»/call-flake.nix:54:19:
           53|
           54|           flake = import (outPath + "/flake.nix");
             |                   ^
           55|

       … while realising the context of a path

       … while calling the 'fetchTree' builtin
         at «nix-internal»/call-flake.nix:48:15:
           47|               # FIXME: remove obsolete node.info.
           48|               fetchTree (node.info or {} // removeAttrs node.locked ["dir"]);
             |               ^
           49|

       … while fetching the input 'github:nix-community/home-manager/a46e702093a5c46e192243edbd977d5749e7f294?narHash=sha256-qjEI64RKvDxRyEarY0jTzrZMa8ebezh2DEZmJJrpVdo%3D'

       error: Failed to open archive (Source threw exception: error: unable to download 'https://github.com/nix-community/home-manager/archive/a46e702093a5c46e192243edbd977d5749e7f294.tar.gz': HTTP error 302 (curl error: Failed to open/read local data from file/application))
```

Looking into it more verbose, there is a netrc error. Just trying with curl, yields:
```
❯ curl -n --netrc-file /run/agenix/attic-pull https://github.com/nix-community/home-manager/archive/8cf9cb2ee78aa129e5b8220135a511a2be254c0c.tar.gz
curl: (26) .netrc parser error
```
So this seems to be a duplicate of https://github.com/NixOS/nixpkgs/issues/356114
