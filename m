From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 09 Apr 2024 15:43:00 +0000
Message-ID: <301350.rc1557881168@nixpkgs.nixlore.dev>
In-Reply-To: <301350.rc1550648649@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.rc1550648649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1557881168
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

Oh actually [Philip's reply](https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2043165149) gives a good reason for wanting the currying: It keeps it very easy to use. So I think it's fine.

If we need more flexibility in the future, we can introduce `substituteAttrsWith { ... }`. Having such -`With` variants is establishing itself as a pattern for taking an attribute set for more configurability.
