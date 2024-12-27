From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: support rootless containers & healthchecks
Date: Fri, 27 Dec 2024 15:28:35 +0000
Message-ID: <368565.rc1898578104@nixpkgs.nixlore.dev>
In-Reply-To: <368565.patch.7d443d378b07@nixpkgs.nixlore.dev>
References: <368565@nixpkgs.nixlore.dev> <368565.patch.7d443d378b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368565#discussion_r1898578104
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -372,16 +413,20 @@ let
> [...]
>      {
>        wantedBy = [ ] ++ optional (container.autoStart) "multi-user.target";
> -      wants = lib.optional (
> -        container.imageFile == null && container.imageStream == null
> -      ) "network-online.target";
> +      wants =
> +        lib.optional (container.imageFile == null && container.imageStream == null) "network-online.target"
> +        ++ lib.optional dependOnLingerService "linger-users.service";

Still kinda amazing, how this is the result of an RFC that has

> We want a unified Nix code style that's consistent with itself, easily readable, accessible and __results in readable diffs.__

(emphasis mine) as explicit goal.
