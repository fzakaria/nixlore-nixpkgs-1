From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Mon, 13 Apr 2026 17:14:45 +0000
Message-ID: <488057.rc3074634721@nixpkgs.nixlore.dev>
In-Reply-To: <488057.patch.f280f7c54501@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.patch.f280f7c54501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r3074634721
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260413171445.d8tT8Pm-eXQbeUn4YfT3iwmyLvwQcC8bN4E_pKObXZM@z>

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -42,6 +45,12 @@ let
>      RestrictNamespaces = true;
>      RestrictRealtime = true;
>      RestrictSUIDSGID = true;
> +    SystemCallFilter = [
> +      "@system-service"
> +      "~@privileged"
> +      "@chown"

What do we need chown for?
