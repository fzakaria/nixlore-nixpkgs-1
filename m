From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 16 Oct 2024 16:37:14 +0000
Message-ID: <326372.rc1803459690@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1803448138@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1803448138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1803459690
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,258 @@
> [...]
> +        MemoryDenyWriteExecute = true;
> +
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@resources"
> +          "~@privileged"
> +        ];
> +        SystemCallArchitectures = "native";

this should have been resolved with #344770, though it may have not been backported.
