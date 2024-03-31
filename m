From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Sun, 31 Mar 2024 20:50:38 +0000
Message-ID: <299622.c2028901579@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2028901579
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm putting off the ShellCheck-based tests while waiting for #300538, and add some tests that checks the existence and precedence of CMake flags.

The new test cases (`tests.cmake-args-*`) does not depend on `cmake.outPath`, so they can be run when `setup-hook.sh` gets modified. In addition, they checks the behavior of `setup-hook.sh` dynamically instead of just lint it.

The change of the script reflects the Nixpkgs infrastructure changes. I would expect further adaption to meet the need of structural build specification.

The behavior of the CMake binary itself is guarded during the bootstrapping process, as a large number of `cmake` dependencies are CMake-based projects. It would be changed to add/adjust the way of specifying the CMake definitions, for example. As setup hooks are not quite easy to debug, some light tests like these would still be helpful.
