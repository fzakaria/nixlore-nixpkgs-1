From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Wed, 03 Apr 2024 23:41:06 +0000
Message-ID: <301350.rc1550648649@nixpkgs.nixlore.dev>
In-Reply-To: <301350.r1978299520@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.r1978299520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1550648649
X-GitHub-Login: ghost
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

why two arguments rather than just an attribute set?

```nix
substituteAttrs { src = ./the/source; subAttrs = { a = xxx; b = zzz; }; };
```
