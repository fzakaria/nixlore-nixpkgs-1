From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 20 Jun 2025 06:13:31 +0000
Message-ID: <391544.rc2158130254@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2157646529@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2157646529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2158130254
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1463,8 +1561,33 @@ let
>          Fixing is not trivial, we appreciate any help!
>          :::
>        */
> -      addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
> -
> +      addCheck =

(Outlook) To fix `addCheck` i would propose to disable or warn on *typeMerging*
via
`addCheck = t: t // { typeMerge = _: null; ... };`
or
``addCheck = t: t // { typeMerge = lib.warn "addCheck added check was discarded, ....to that and this instead" t.typeMerge ... };``

I am not sure if we can easily do that because it is a breaking change and belongs into its own PR.
But that would make it more *safe* to use.
