From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Sun, 29 Dec 2024 22:40:39 +0000
Message-ID: <361257.rc1899203261@nixpkgs.nixlore.dev>
In-Reply-To: <361257.patch.e209fe15e6f0@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.patch.e209fe15e6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1899203261
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
> @@ -1,16 +1,13 @@
> [...]
>          if true  ==         v then "yes"
>          else if false ==    v then "no"
>          else if types.path.check v then ''"${v}"''
> -        else generators.mkValueStringDefault {} v;
> +        else lib.generators.mkValueStringDefault {} v;
>    mkKeyValueTinyproxy = {
> -    mkValueString ? mkValueStringDefault {}
> +    mkValueString ? lib.generators.mkValueStringDefault {}

these lines were manually changed
