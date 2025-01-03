From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python313Packages.pyzmq: disable flaky tests
Date: Fri, 03 Jan 2025 02:07:02 +0000
Message-ID: <367255.rc1901418472@nixpkgs.nixlore.dev>
In-Reply-To: <367255.rc1901411023@nixpkgs.nixlore.dev>
References: <367255@nixpkgs.nixlore.dev> <367255.rc1901411023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367255#discussion_r1901418472
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
> @@ -63,6 +63,8 @@ buildPythonPackage rec {
>      rm -r zmq
>    '';
>  
> +  pytestFlagsArray = [ "-m 'not flaky'" ];

tho when I add `__structuredAttrs = true;` both revisions have the same result -- 3 flaky tests are disabled so perhaps it just doesn't matter.
