From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Use `getExe` for `expand-response-params`
Date: Sun, 13 Oct 2024 18:04:45 +0000
Message-ID: <341607.rc1798472853@nixpkgs.nixlore.dev>
In-Reply-To: <341607.patch.e791a35b58b1@nixpkgs.nixlore.dev>
References: <341607@nixpkgs.nixlore.dev> <341607.patch.e791a35b58b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341607#discussion_r1798472853
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -733,7 +733,7 @@ stdenvNoCC.mkDerivation {
>  
>      # for substitution in utils.bash
>      # TODO(@sternenseemann): invent something cleaner than passing in "" in case of absence
> -    expandResponseParams = "${expand-response-params}/bin/expand-response-params";
> +    expandResponseParams = lib.optionalString (expand-response-params != "") (lib.getExe expand-response-params);

The change is okay because `-x` (executable) in  https://github.com/NixOS/nixpkgs/blob/01f064c99c792715054dc7a70e4c1626dbbec0c3/pkgs/build-support/wrapper-common/utils.bash#L128 
fails if `""`
```
$ test -x ""
$ echo $?
1
```
