From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llef: unstable-2023-10-18 -> 1.1.0
Date: Thu, 18 Apr 2024 04:44:43 +0000
Message-ID: <303800.rc1569962135@nixpkgs.nixlore.dev>
In-Reply-To: <303800@nixpkgs.nixlore.dev>
References: <303800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303800#discussion_r1569962135
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/default.nix b/pkgs/development/compilers/llvm/git/default.nix
> @@ -62,6 +62,12 @@ in let
>  
>    inherit (import ../common/common-let.nix { inherit lib fetchFromGitHub release_version gitRelease officialRelease monorepoSrc'; }) llvm_meta monorepoSrc;
>  
> +  lldbPlugins = lib.makeExtensible (lldbPlugins: let
> +    callPackage = newScope (lldbPlugins // { inherit stdenv; inherit (tools) lldb; });

Please make the attribute set being appended onto `lldbPlugins` multi line.
