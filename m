From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Thu, 28 Mar 2024 08:50:17 +0000
Message-ID: <299622.c2024692289@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2024692289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please split the `__structuredAttrs` support and `cmakeDFlagAttrs` feature into separate commits or PRs? The former is trivially mergeable but the second would deserve a bit of discussion.

----

As for name, I believe CMake calls the `-D` flags [definitions](https://cmake.org/cmake/help/latest/command/target_compile_definitions.html#command:target_compile_definitions).

Other questions:
- How does the `dFlags` interact with regular `flags` – which should take precedence when there are collisions.
- With indexed arrays/strings, it is quite easy to add a flag to the start to make it overridable. Do we want this feature with the associative arrays? I guess the writer can always check if the key is in the array and not override it then – the prepending would already have to be done in shell.
- Is the `eval` variant something we want, or is it obscure enough that it can be done in shell when needed. I know it could be useful sometimes but is it worth it the increased API surface and reduced consistency (people might start to expect it in any other `flags`-type variable)?
