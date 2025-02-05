From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Wed, 05 Feb 2025 20:07:24 +0000
Message-ID: <379688.rc1943598854@nixpkgs.nixlore.dev>
In-Reply-To: <379688.patch.d924d6635fe8@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev> <379688.patch.d924d6635fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#discussion_r1943598854
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
> @@ -145,7 +162,12 @@ let
> [...]
>              systemd.services.nginx.wantedBy = lib.mkForce [ ];
>  
> -            systemd.services.certmgr.after = [ "cfssl.service" ];
> +            systemd.services.certmgr.after = [
> +              "cfssl.service"
> +              # make sure nginx starts up first so we can check that certmgr
> +              # restarts it
> +              "nginx.service"

Part of the test checks that nginx starts twice but in practice, cfssl was starting before nginx so nginx only ends up starting once since cfssl restarts it before it has started.
