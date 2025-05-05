From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dump1090-fa: init
Date: Mon, 05 May 2025 13:31:27 +0000
Message-ID: <381375.rc2073458151@nixpkgs.nixlore.dev>
In-Reply-To: <381375.rc2073446881@nixpkgs.nixlore.dev>
References: <381375@nixpkgs.nixlore.dev> <381375.rc2073446881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381375#discussion_r2073458151
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dump1090-fa.md b/nixos/modules/services/misc/dump1090-fa.md
> @@ -0,0 +1,29 @@
> [...]
> +      listen = [{
> +        addr = "127.0.0.1";
> +        port = 8080;
> +      }];
> +    locations = {
> +      "/".alias = "${pkgs.dump1090-fa}/share/dump1090/";
> +      "/data/".alias = "/run/dump1090-fa/";
> +      };

Yeah, this is what happens doing two things together, my bad.
Fixed however, I also removed the `config` top level argument that is not used anymore.
