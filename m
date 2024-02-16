From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 04:11:18 +0000
Message-ID: <289108.rc1491935703@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#discussion_r1491935703
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/patch/remove-git.patch b/pkgs/tools/misc/ollama/patch/remove-git.patch
> @@ -0,0 +1,71 @@
> [...]
> +-        echo "Cleaning up old submodule"
> +-        rm -rf ${LLAMACPP_DIR}
> +-    fi
> +-    git submodule init
> +-    git submodule update --force ${LLAMACPP_DIR}
> +-
> +-}
> ++git_module_setup() { :; }

Replacing the whole thing is brittle and will cause conflicts if upstream changes anything. How about setting `OLLAMA_SKIP_PATCHING` instead for the build, so the function doesn't run?
