From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: use bash with fallback $PATH consisting of basic shell utils
Date: Sat, 11 Nov 2023 12:07:43 +0000
Message-ID: <265041.c1806799494@nixpkgs.nixlore.dev>
In-Reply-To: <265041@nixpkgs.nixlore.dev>
References: <265041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265041#issuecomment-1806799494
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bazel-build-jaxlib> src/main/tools/process-wrapper-legacy.cc:80: "execvp(/nix/store/j2l90z41r5c85zpfbj91dsxycm6mm8s9-bash/bin/bash, ...)": No such file or directory

I'm pretty sure this is my `bashWithDefaultShellUtils`. I forgot properly add it as a buildInput of Bazel so it wasn't guaranteed to be available at runtime when `bazel` is used to build other derivations.
