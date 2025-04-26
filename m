From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Sat, 26 Apr 2025 05:08:41 +0000
Message-ID: <400458.rc2061170156@nixpkgs.nixlore.dev>
In-Reply-To: <400458.rc2061164524@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev> <400458.rc2061164524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#discussion_r2061170156
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -19,7 +19,10 @@ in
>      };
>  
>      extraPatches = [ ./ssh-keysign-8.5.patch ];
> -    extraMeta.maintainers = lib.teams.helsinki-systems.members ++ [ lib.maintainers.philiptaron ];
> +    extraMeta = {
> +      maintainers = [ lib.maintainers.philiptaron ];

Yeah, but if we do it case by case like that it'll be more inconsistent than doing it all at once. I'd rather what @johnrtitor said.
