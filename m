From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix claiming of instance
Date: Tue, 27 May 2025 19:25:22 +0000
Message-ID: <410815.rc2110026024@nixpkgs.nixlore.dev>
In-Reply-To: <410815.rc2106346698@nixpkgs.nixlore.dev>
References: <410815@nixpkgs.nixlore.dev> <410815.rc2106346698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410815#discussion_r2110026024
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

Good point, I was confused by your proposal since `LoadCredential` only creates a file which you can use. The question is, how do we tell the user to update their token file? Since this is a breaking change
