From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: fix shellcheck findings with enableStrictShellChecks enabled
Date: Fri, 18 Oct 2024 22:35:42 +0000
Message-ID: <349573.rc1807071010@nixpkgs.nixlore.dev>
In-Reply-To: <349573.patch.8e6cc2f3f6b2@nixpkgs.nixlore.dev>
References: <349573@nixpkgs.nixlore.dev> <349573.patch.8e6cc2f3f6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349573#discussion_r1807071010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -206,14 +206,14 @@ let
>                      if out=$(ip addr replace "${cidr}" dev "${i.name}" 2>&1); then
>                        echo "done"
>                      else
> -                      echo "'ip addr replace "${cidr}" dev "${i.name}"' failed: $out"
> +                      echo "'ip addr replace \"${cidr}\" dev \"${i.name}\"' failed: $out"

I did this:
```suggestion
                      echo "'ip addr replace ${cidr} dev ${i.name}' failed: $out"
```
but I think your variant is more correct when I think about it
