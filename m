From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 05:29:13 +0000
Message-ID: <369304.c2568711403@nixpkgs.nixlore.dev>
In-Reply-To: <369304@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#issuecomment-2568711403
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, isn't it just `${src//.tar.gz/}`?

That is what I did first 
```nix
    set -x
    echo $src
    cd \$\{src//.tar.gz/\};
```
Escaping the characters so that nix does not parse it. 

but that fails - 
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/972jwlhgjhxq3gq3xmcbzqlw8gzjqfry-epson-inkjet-printer-escpr-1.8.6-1.tar.gz
source root is epson-inkjet-printer-escpr-1.8.6
++++ echo /nix/store/972jwlhgjhxq3gq3xmcbzqlw8gzjqfry-epson-inkjet-printer-escpr-1.8.6-1.tar.gz
/nix/store/972jwlhgjhxq3gq3xmcbzqlw8gzjqfry-epson-inkjet-printer-escpr-1.8.6-1.tar.gz
++++ cd '${src//.tar.gz/}'
/nix/store/d0gfdcag8bxzvg7ww4s7px4lf8sxisyx-stdenv-linux/setup: line 229: cd: ${src//.tar.gz/}: No such file or directory
+ exitHandler
+ exitCode=1
```
