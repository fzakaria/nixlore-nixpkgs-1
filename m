From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Fri, 05 Jan 2024 18:11:57 +0000
Message-ID: <262152.c1879076659@nixpkgs.nixlore.dev>
In-Reply-To: <262152@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#issuecomment-1879076659
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `--repo_env` and `--action_env` it's possible to set `PATH` and even `LD_LIBRARY_PATH` but some rules override that and pretend to be in control while in reality they rely on implicit non-hermetic dependencies in FHS locations.

Another rabbit hole with this is it's possible to undo nixos glibc&bazel patches, tweak bazel build once, and then run builds in specially-crafted buildFHSEnv. So rules that expect to work with empty env/path will fallback to fhs through glibc (hence need to unpatch it, nixos disables fhs fallback) and find whatever is put into fhs (and needs to be in fhs as this is where glibc would look on empty env). Also for dynamic linking it might be needed to also undo ld.so.cache fallback patch and put libs into cache in fhs env. To make it bazel cache friendly probably still makes sense to add `--repo_env` and `--action_env` to `bazelrc`
