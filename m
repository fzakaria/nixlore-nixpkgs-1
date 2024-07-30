From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Tue, 30 Jul 2024 14:45:52 +0000
Message-ID: <329939.rc1697100392@nixpkgs.nixlore.dev>
In-Reply-To: <329939.rc1692718164@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.rc1692718164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1697100392
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -41,6 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        ''}
>  
>        ln -s "$out/bin/vcpkg" "$out/share/vcpkg/vcpkg"
> +      echo '{ "readonly": true, "usegitregistry": true, "deployment": "Git", "embeddedsha": "f7423ee180c4b7f40d43402c2feb3859161ef625" }' > "$out/share/vcpkg/vcpkg-bundle.json"

I saw that `leaveDotGit` uses `builtin.fetchGit` internally. I changed it to use git to get the value of embeddedsha
