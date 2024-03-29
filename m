From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Fri, 29 Mar 2024 00:17:47 +0000
Message-ID: <299622.c2026362984@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2026362984
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar According to the [`cmake` man page 1](https://cmake.org/cmake/help/latest/manual/cmake.1.html), the *last* argument takes precedence over previous ones.

In the current interface, one overrides a CMake cache variable already specified by a flag by *appending* the new flag to `cmakeFlagsArray`. The current precedence: cmake-setup-hook-provided default < `cmakeFlags` < `cmakeFlagsArray` is quite reasonable IMO.
