From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Tue, 09 Jan 2024 20:33:09 +0000
Message-ID: <278907.c1883749389@nixpkgs.nixlore.dev>
In-Reply-To: <278907@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#issuecomment-1883749389
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

redbean is basically a binary build produced in this nixpkg: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/by-name/co/cosmopolitan/package.nix#L86

Btw. realize I'm a complete nixos noob, and I couldn't even use the cosmopolitan package (no idea where it installs what).
Instead I've always relied on podman to build stuff:

```
FROM alpine:latest

RUN apk add git bash make clang gcc g++ linux-headers

RUN git clone https://github.com/jart/cosmopolitan /cosmo --depth=1 

# install and precompile simplest app (to speed up successive builds
RUN cd /cosmo && \
    mkdir -p o/third_party/gcc && \
    cd o/third_party/gcc && \
    wget https://cosmo.zip/pub/cosmocc/cosmocc.zip && \
    unzip cosmocc.zip && \
    cd - && \
    o//third_party/gcc/bin/make o//tool/net/redbean.com
```

I feel like this PR is going a bit beyond my current skillset, and I feel a bit worried I'm turning this PR into a nix course.
I guess the cosmpolitan nix-package should somehow be imported in this package, on the other hand the cosmopolitan-package might actually be the one shipping all the .COM binaries (like redbean).
