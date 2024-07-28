From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Sun, 28 Jul 2024 00:55:18 +0000
Message-ID: <329939.rc1694038705@nixpkgs.nixlore.dev>
In-Reply-To: <329939.rc1692718164@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.rc1692718164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1694038705
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -41,6 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        ''}
>  
>        ln -s "$out/bin/vcpkg" "$out/share/vcpkg/vcpkg"
> +      echo '{ "readonly": true, "usegitregistry": true, "deployment": "Git", "embeddedsha": "f7423ee180c4b7f40d43402c2feb3859161ef625" }' > "$out/share/vcpkg/vcpkg-bundle.json"

I think we could use replace the tag with the commit hash in `src.rev`, and create an update script that makes sure to resolve the next stable tag's commit hash and set that instead of the tag. Normally it wouldn't make sense since the tag is a better revision to target, but here we have an actual use case for it.

> When asking Billy O'Neal about documentation for that file, he answered me that there's no documentation for it. Given that this file is intended to be written by those who ship vcpkg, and that the only official distributions of vcpkg right now is by microsoff, I could see why they haven't taken the time to document it.

Do you know whether we have any guarantees (or at least hopes) of stability here? Or could this interface change at any time? It would be nice not to have to rethink this solution in the near future, in case the inner workings are changed up.
