From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minio: replace deprecated --config-dir with --certs-dir
Date: Mon, 02 Dec 2024 06:57:53 +0000
Message-ID: <288183.rc1865317688@nixpkgs.nixlore.dev>
In-Reply-To: <288183.patch.0b5a7681a821@nixpkgs.nixlore.dev>
References: <288183@nixpkgs.nixlore.dev> <288183.patch.0b5a7681a821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288183#discussion_r1865317688
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -89,11 +89,16 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    imports = [(lib.mkRenamedOptionModuleWith {

I think this needs to go above.
