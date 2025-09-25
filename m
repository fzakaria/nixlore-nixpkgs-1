From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Thu, 25 Sep 2025 17:07:37 +0000
Message-ID: <417048.c3335114799@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3335114799
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I mean is that this package depends on the nodejs package, which has quite a large closure size.
This isn't normal, no. `nodejs` should just be a build-time dependency.

If we compare the following:
```
$ nix-store -q --tree /nix/store/46xgz72mr2ppk40sd9crn9jcpsqbc31g-element-desktop-1.11.112|grep nodejs
[nothing]
```
with
```
$ nix-store -q --tree /nix/store/03fmf4hyy77s28kyfn6ak09dsp70jism-joplin-desktop-3.4.12|grep nodejs                                                                                                    
├───/nix/store/1x276grqkqal97vbf7xrna218jr2kv84-nodejs-22.19.0-source
├───/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0
│   └───/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0 [...]
$ nix path-info --recursive --closure-size --human-readable /nix/store/1x276grqkqal97vbf7xrna218jr2kv84-nodejs-22.19.0-source
/nix/store/1x276grqkqal97vbf7xrna218jr2kv84-nodejs-22.19.0-source        474.3M
$ nix path-info --recursive --closure-size --human-readable /nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0
[…]
/nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0               208.2M
```

This is likely because something in the build references this, but I'd assume/hope this isn't actually needed at runtime.
