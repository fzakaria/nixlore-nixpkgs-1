From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Mon, 27 Nov 2023 16:12:48 +0000
Message-ID: <268806.rc1406407796@nixpkgs.nixlore.dev>
In-Reply-To: <268806.patch.86efccfa45b0@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev> <268806.patch.86efccfa45b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#discussion_r1406407796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1144,18 +1144,20 @@ in
>        }
>  
>        {
> -        assertion = cfg.package.pname != "nginxQuic" -> !(cfg.enableQuicBPF);
> +        assertion = cfg.package.pname != "nginxQuic" && cfg.package.pname != "AngieQuic" -> !(cfg.enableQuicBPF);

We should add some sort of metadata if this list gets even longer
