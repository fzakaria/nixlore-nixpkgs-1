From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Fri, 15 Mar 2024 17:48:19 +0000
Message-ID: <294516.rc1526636007@nixpkgs.nixlore.dev>
In-Reply-To: <294516.patch.dcdc1fdccb4a@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev> <294516.patch.dcdc1fdccb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#discussion_r1526636007
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18230,6 +18230,13 @@ with pkgs;
>    apacheAnt = callPackage ../development/tools/build-managers/apache-ant { };
>    ant = apacheAnt;
>  
> +  patchAntBuildfilesHook = makeSetupHook {

About the name (patchAntBuildfilesHook), do you imagine that other kind of patching will happen here, or will this be a hook only for fixing the timestamp? (If the latter, maybe we could come up with a more specific name?)
