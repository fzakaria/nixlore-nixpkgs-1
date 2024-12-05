From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Thu, 05 Dec 2024 15:31:08 +0000
Message-ID: <355973.rc1871597130@nixpkgs.nixlore.dev>
In-Reply-To: <355973.rc1870228850@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev> <355973.rc1870228850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#discussion_r1871597130
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -11,11 +14,16 @@ lib.makeOverridable (
>  , ... # For hash agility
>  }@args:
>  
> +assert (lib.assertMsg (lib.xor (tag == null) (rev == null)) "fetchFromGitHub requires either `rev` xor `tag`.");

Once the HEAD issue is resolved, we can simply use this logic too.
