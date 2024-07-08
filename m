From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Mon, 08 Jul 2024 14:40:09 +0000
Message-ID: <318614.c2214270341@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2214270341
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the CMake configuration setup hook, the original implementation prepends the default flags to the `cmkeFlags` shell variable through string concatenation, inherently prone to incorrect argument separation due to spaces, tabs, or newlines inside the definition value. The revised implementation in this PR inherits such a design pattern and its inherent weakness.

We should collect command-line arguments using Bash arrays whenever possible to fix such design flaws.

In the implementation proposed by #299622, I collect flags into the `cmakeFlagsArray` Bash array. This not only fixes the space-separation issue but also integrates all flags into one global shell variable (instead of both `cmakeFlags` and `cmakeFlagsArray`), opening the possibility to extract the flag-collection functionality into an independent Bash function to be utilized by other workflows in the future.
