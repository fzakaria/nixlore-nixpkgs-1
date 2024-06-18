From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Tue, 18 Jun 2024 07:21:57 +0000
Message-ID: <318226.c2175370938@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2175370938
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was not finding pkgconfig in some cases (plasma5Packages.libksysguard) so switched strategy and just patched out using `bin` as a prefix if `NIXPKGS_CMAKE_DISABLE_BIN_PREFIX` is set, and set it when calling cmake as part of the configure. kind of gross but does the trick.

[edit] can fix plasma5Packages.libksysguard with the old (non c++)  patch. pkgconfig worked fine but had its own custom FindNL.cmake code which searches for headers / libraries using `include` and `lib` which made the paths in CMAKE_INCLUDE_PATH look like `path-dev/include/include`. so made sure CMAKE_INCLUDE_PATH, etc, needs to contain the bare `path-dev` as well -- same goes fro CMAKE_LIBRARY_PATH.
