From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 04:13:18 +0000
Message-ID: <289108.rc1491936493@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#discussion_r1491936493
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/patch/remove-git.patch b/pkgs/tools/misc/ollama/patch/remove-git.patch
> @@ -0,0 +1,71 @@
> [...]
> +-        for patch in ../patches/*.diff; do
> +-            for file in $(grep "^+++ " ${patch} | cut -f2 -d' ' | cut -f2- -d/); do
> +-                (cd ${LLAMACPP_DIR}; git checkout ${file})
> +-            done
> +-        done
> +-    fi
> +-}
> ++cleanup() { :; }

Same:
```
return
```
at the top should do the trick
