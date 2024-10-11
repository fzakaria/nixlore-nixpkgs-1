From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshBootstrapTools.bootstrapTools: update for new SDK pattern
Date: Fri, 11 Oct 2024 22:34:45 +0000
Message-ID: <348000.rc1797474330@nixpkgs.nixlore.dev>
In-Reply-To: <348000.patch.22885f81c5f8@nixpkgs.nixlore.dev>
References: <348000@nixpkgs.nixlore.dev> <348000.patch.22885f81c5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348000#discussion_r1797474330
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/test-bootstrap-tools.nix b/pkgs/stdenv/darwin/test-bootstrap-tools.nix
> @@ -30,7 +31,7 @@ builtins.derivation {
>      mkdir -p $out/bin
>  
>      for exe in $tools/bin/*; do
> -      [[ $exe =~ bunzip2|codesign.*|false|install_name_tool|ld|lipo|pbzx|ranlib|rewrite-tbd|sigtool ]] && continue
> +      [[ $exe =~ bunzip2|codesign.*|false|install_name_tool|jq|ld|lipo|pbzx|ranlib|sigtool|tapi ]] && continue

jq should support `jq --version` and return 0 so the test passes. is there a way to run `tapi` that will return 0, maybe `tapi -h` or `tapi -v` ? if so can just add below `sigtool -h` so all programs get run in the test.
