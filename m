From: "mtpham99" <mtpham99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ --print-file-name does not find libc++.modules.json with libcxxStdenv which is used by Cmake to enable std module support
Date: Wed, 22 Jan 2025 13:47:30 +0000
Message-ID: <370217.c2607296089@nixpkgs.nixlore.dev>
In-Reply-To: <370217@nixpkgs.nixlore.dev>
References: <370217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370217#issuecomment-2607296089
X-GitHub-Login: mtpham99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't help with the issue, but if you just want a workaround to get `import std;` working, you can just "patch" the cmake module `Clang-CXX-CXXImportStd.cmake` to explicitly replace the `-print-file-name=libc++.modules.json` with a full path.

I made a nix-shell to do this [here](https://github.com/mtpham99/nixshell-cpp23-stdmodule).
