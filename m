From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix claiming of instance
Date: Mon, 26 May 2025 00:16:10 +0000
Message-ID: <410815.rc2106350419@nixpkgs.nixlore.dev>
In-Reply-To: <410815.rc2106346698@nixpkgs.nixlore.dev>
References: <410815@nixpkgs.nixlore.dev> <410815.rc2106346698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410815#discussion_r2106350419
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

OK. To answer my own question, `LoadCredential` (which was already used for the previous pre-setup script) just makes a secret file accessible to the service itself through a known path.

For here I think the right way would be to set an `EnvironmentFile`. Which would require as content `NETDATA_CLAIM_TOKEN=<the token>` inside the file.
