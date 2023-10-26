From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Thu, 26 Oct 2023 02:20:13 +0000
Message-ID: <263242.rc1372497949@nixpkgs.nixlore.dev>
In-Reply-To: <263242@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1372497949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris_server/default.nix b/pkgs/development/python-modules/mpris_server/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "0.4.2";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    pname = "mpris_server";
> +    inherit version;
> +    hash = "sha256-p3nM80fOMtRmeKvOXuX40Fu9xH8gPgYyneXbUS678fE=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "alexdelorenzo";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-9VEok2eiGKOQDUxBC29z7Y/bQwZc5Ts1prKJMEY7pGs=";
  };
```
version 0.4.3 is not on PyPi but is the latest on github. the only difference to 0.4.2 is a 1 line change that fixes a typo (MUTE_VAL does not exits) that can result in a NameError exception.
```
diff -r mpris_server-0.4.2/mpris_server/interfaces/player.py mpris_server-0.4.3/mpris_server/interfaces/player.py
365c365
<     elif value == MUTE_VAL:
---
>     elif value == MUTE_VOL:
```
