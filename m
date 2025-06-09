From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix claiming of instance
Date: Mon, 09 Jun 2025 13:39:47 +0000
Message-ID: <410815.rc2135744865@nixpkgs.nixlore.dev>
In-Reply-To: <410815.rc2106346698@nixpkgs.nixlore.dev>
References: <410815@nixpkgs.nixlore.dev> <410815.rc2106346698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410815#discussion_r2135744865
X-GitHub-Login: rhoriguchi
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

The script is beeing deprecated https://github.com/netdata/netdata/blob/74273e64ab2fa862fd3919ef2445dadc2b9488b8/src/claim/netdata-claim.sh.in#L106
> warning "This script is deprecated and will be officially unsupported in the near future. Please either use the kickstart script with the appropriate '--claim-*' options, or directly write out the claiming configuration instead."
