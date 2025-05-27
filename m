From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix claiming of instance
Date: Tue, 27 May 2025 20:08:28 +0000
Message-ID: <410815.rc2110099840@nixpkgs.nixlore.dev>
In-Reply-To: <410815.rc2106346698@nixpkgs.nixlore.dev>
References: <410815@nixpkgs.nixlore.dev> <410815.rc2106346698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410815#discussion_r2110099840
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -329,83 +336,66 @@ in
>          }
>          // lib.optionalAttrs (!cfg.enableAnalyticsReporting) {
>            DO_NOT_TRACK = "1";
> +        }
> +        // lib.optionalAttrs (cfg.claimToken != null) {
> +          NETDATA_CLAIM_TOKEN = cfg.claimToken;

Did netdata deprecate the token format?
