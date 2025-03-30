From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slade: 3.2.6 -> 3.2.7
Date: Sun, 30 Mar 2025 18:00:44 +0000
Message-ID: <375215.c2764676592@nixpkgs.nixlore.dev>
In-Reply-To: <375215@nixpkgs.nixlore.dev>
References: <375215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375215#issuecomment-2764676592
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new issue with SFML is related to https://github.com/NixOS/nixpkgs/issues/394467.

https://github.com/NixOS/nixpkgs/pull/387764 recently updated `sfml` from 2.x to 3.x, which introduced breaking changes. SLADE 3.2.7 added support for SFML 3.x, but `sfml` is built as a set of static libraries instead of shared libraries (while `sfml_2` is built as shared libraries), and SLADE is apparently looking for shared libraries for SFML.

The fact that SFML 3.x defaults to static libraries is an upstream change (compare https://github.com/SFML/SFML/blob/2.6.2/CMakeLists.txt#L47-L51 with https://github.com/SFML/SFML/blob/3.0.0/CMakeLists.txt#L45-L47). Perhaps `BUILD_SHARED_LIBS` should be set to `ON` in `sfml`.

As a workaround, SLADE's derivation could be changed to use `sfml_2` instead of `sfml`.
