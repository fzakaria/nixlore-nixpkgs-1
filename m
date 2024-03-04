From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Mon, 04 Mar 2024 23:01:33 +0000
Message-ID: <278981.r1915508701@nixpkgs.nixlore.dev>
In-Reply-To: <278981@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#pullrequestreview-1915508701
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, though I have one point I'm unsure about (see the annotation below).

Also I have a wish: for my own deployment, I added a wrapper script into my `environment.systemPackages`, like this:

~~~nix
pkgs.writeScriptBin "mollysocket" ''
 export MOLLY_CONF=${configuration}
 exec ${lib.getExe pkgs.mollysocket} "$@"
''
~~~

so that using the mollysocket cli is less awkward and always uses the right config file. Perhaps something like that would also be worth adding to this module?
