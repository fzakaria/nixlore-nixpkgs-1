From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.8.2 -> 0.9.1, libaom: remove butteraugli support
Date: Sun, 21 Jan 2024 07:55:49 +0000
Message-ID: <282472.c1902546030@nixpkgs.nixlore.dev>
In-Reply-To: <282472@nixpkgs.nixlore.dev>
References: <282472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282472#issuecomment-1902546030
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildDocs` was added in fefca2f6222be0235a128c656d06a8215c006426 to avoid a circular dependency with `libavif -> libaom -> libjxl -> graphviz -> gd -> libavif`. Since libaom no longer depends on libjxl this flag can be removed

The override in `top-level/all-packages.nix` disabling building the docs for the libjxl in libaom also needs to be removed
