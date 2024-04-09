From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 09 Apr 2024 15:53:58 +0000
Message-ID: <301350.rc1557898300@nixpkgs.nixlore.dev>
In-Reply-To: <301350.rc1551032652@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.rc1551032652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1557898300
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-attrs.nix b/pkgs/build-support/substitute/substitute-attrs.nix
> @@ -0,0 +1,40 @@
> [...]
> +  { substituteAttrs }:
> +
> +  substituteAttrs ./greeting.txt { world = "hello"; }
> +  ```
> +
> +  See ../../test/substitute for tests
> +*/
> +srcOrAttrs: attrs:

[Philip's comment](https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2043165149) replies to this.

I think the argument order is fine as is. I've never seen the use case of mapping over such a function, it's very rare (and would still work with a `flip`). Also such a use case could also be supported with `substituteAttrs ./. { shell = runtimeShell; }` (substituting all files in the directory).

Instead `substituteAttrs ./file.sh { ... }` looks much cleaner for the majority of use cases, where it's only used once, and the attributes are much longer than the file argument.
