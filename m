From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: convert extraConfig to freeform type
Date: Fri, 29 Dec 2023 01:23:47 +0000
Message-ID: <277019.rc1437940183@nixpkgs.nixlore.dev>
In-Reply-To: <277019.patch.7c1b4b22f98e@nixpkgs.nixlore.dev>
References: <277019@nixpkgs.nixlore.dev> <277019.patch.7c1b4b22f98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277019#discussion_r1437940183
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -82,6 +84,7 @@ in
>  
>    imports = [
>      (mkRenamedOptionModule [ "services" "paperless-ng" ] [ "services" "paperless" ])
> +    (mkRemovedOptionModule [ "services" "paperless" "extraConfig" ] "services.paperless.extraConfig has been replaced by freeform setting services.paperless.settings")

We can probably just make this a renamed module. The new option should be a strict superset of the old.
