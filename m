From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: takes `passthru` and enhance overriding
Date: Sun, 02 Jun 2024 22:51:03 +0000
Message-ID: <294329.rc1623666116@nixpkgs.nixlore.dev>
In-Reply-To: <294329.rc1623603514@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev> <294329.rc1623603514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329#discussion_r1623666116
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -17,6 +18,9 @@ let
>      else builtins.unsafeGetAttrPos "rev" args
>    );
>    baseUrl = "https://${githubBase}/${owner}/${repo}";
> +  newPassthru = passthru // {
> +    inherit rev owner repo;
> +  };

Oops! I see. Let's give developers the power to shadow those attributes if they want to.
