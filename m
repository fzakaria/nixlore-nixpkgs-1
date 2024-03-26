From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set OMP_NUM_THREADS=1 by default
Date: Tue, 26 Mar 2024 12:57:50 +0000
Message-ID: <299008.rc1539174852@nixpkgs.nixlore.dev>
In-Reply-To: <299008.patch.70fa188e175a@nixpkgs.nixlore.dev>
References: <299008@nixpkgs.nixlore.dev> <299008.patch.70fa188e175a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299008#discussion_r1539174852
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -27,6 +27,8 @@ let
>        name = "paperless_ngx_nltk_data";
>        paths = pkg.nltkData;
>      };
> +  } // optionalAttrs (cfg.opemMPThreadingWorkaround) {

ahhh you also need to change it here
