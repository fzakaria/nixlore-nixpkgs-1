From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/avahi-daemon:_let_nssmdns{4,6}_options_af?= =?utf-8?q?fect_also_non-minimal_=E2=80=A6?=
Date: Tue, 09 Jan 2024 09:47:37 +0000
Message-ID: <279433.rc1445860080@nixpkgs.nixlore.dev>
In-Reply-To: <279433.patch.e23da86b18bd@nixpkgs.nixlore.dev>
References: <279433@nixpkgs.nixlore.dev> <279433.patch.e23da86b18bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279433#discussion_r1445860080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -274,17 +274,17 @@ in
> [...]
> +        "mdns4"
>        else
>          "";
>      in optionals (cfg.nssmdns4 || cfg.nssmdns6) (mkMerge [
> -      (mkBefore [ "${mdnsMinimal} [NOTFOUND=return]" ]) # before resolve
> -      (mkAfter [ "mdns" ]) # after dns
> +      (mkBefore [ "${mdns}_minimal [NOTFOUND=return]" ]) # before resolve
> +      (mkAfter [ "${mdns}" ]) # after dns

That's really smart and avoids increasing the diff. I really like it.
