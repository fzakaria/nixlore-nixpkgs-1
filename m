From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson2env: add tests
Date: Fri, 31 May 2024 11:00:18 +0000
Message-ID: <316029.rc1622244819@nixpkgs.nixlore.dev>
In-Reply-To: <316029.rc1621687862@nixpkgs.nixlore.dev>
References: <316029@nixpkgs.nixlore.dev> <316029.rc1621687862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316029#discussion_r1622244819
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ejson2env/test-decryption.nix b/pkgs/tools/admin/ejson2env/test-decryption.nix
> @@ -0,0 +1,17 @@
> +{ ejson2env, runCommand }:
> +runCommand "check-ejson2env.sh" {} ''

A recommended alternative.

The second argument to `runCommand` declares an environment, similar to like the body of `mkDerivation`.
Then, instead of using things like `${pkg}/bin/prog`, just declare `pkg` as a nativeBuildInput and use  `prog` directly.
