From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stp: 2.3.3 -> 2.3.4; fix tests; fix aarch64 compatibility; fix Python bindings; fix Darwin compatibility
Date: Sat, 19 Oct 2024 03:52:11 +0000
Message-ID: <348447.rc1807178286@nixpkgs.nixlore.dev>
In-Reply-To: <348447@nixpkgs.nixlore.dev>
References: <348447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348447#discussion_r1807178286
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/stp/default.nix b/pkgs/applications/science/logic/stp/default.nix
> @@ -36,30 +41,62 @@ stdenv.mkDerivation rec {
> [...]
> +    ln -s ${outputcheck} deps/OutputCheck
> +  '';
> +
> +  doCheck = true;
> +
> +  postInstall = ''
> +    # Clean up installed gtest/gmock files that shouldn't be there.
> +    find $out/ \( -iname '*gtest*' -o -iname '*gmock*' \) -print | while read -r file; do

could a globstar be just as effective?

```suggestion
    shopt -s globstar
    for file in $out/**/*gtest* $out/**/*gmock*; do
```
