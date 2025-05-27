From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: merge recursively with extraJsonFile
Date: Tue, 27 May 2025 19:56:56 +0000
Message-ID: <411439.rc2110082581@nixpkgs.nixlore.dev>
In-Reply-To: <411439.rc2109959207@nixpkgs.nixlore.dev>
References: <411439@nixpkgs.nixlore.dev> <411439.rc2109959207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411439#discussion_r2110082581
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -185,7 +185,19 @@ let
> [...]
> +                reduce b[] as $i (a;
> +                  reduce ($i|keys_unsorted[]) as $k (.;
> +                    .[$k] = if ($i[$k]|type) == "object" then deepmerge({}; [.[$k]//{},$i[$k]])
> +                            elif ($i[$k]|type) == "array" then (.[$k]+$i[$k]|unique)
> +                            else $i[$k] end));
> +              deepmerge({}; .)
> +            ' ${provisionStateJson} ${cfg.provision.extraJsonFile})
> +      ''

Definitely `*d`. I am pushing the changes in a second.

edit: nvm. so `*d` avoids having duplicates in the arrays, but also seems to replace items in the array sometimes?

edit 2: I figured it out.
