From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Wed, 09 Oct 2024 13:53:54 +0000
Message-ID: <347194.c2402416949@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#issuecomment-2402416949
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Questions:

When passing `makeWrapperArgs` to `buildPython*` as an argument (attribute), it will be passed as an environment variable (containing a space-separated string) to the build script. However, people assume it would be a Bash array when changing it inside `preFixup`.
- Should we adapt to it and transparently convert the values from the Nix derivation attribute to a Bash array as well, or should we fix the Nix expressions that treats them as arrays?
- How should we fix the expressions mentioned above? Should we add `__structuredAttrs = true` to make `makeWrapperArgs` a Bash array, or should we use `appendToVar` to append elements to it? `appendToVar` inherently can't handle space-containing arguments. I'm unsure if adding `__strucutredAttrs = true` to a package expression would be considered backward-incompatible.
