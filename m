From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix claiming of instance
Date: Mon, 26 May 2025 00:05:45 +0000
Message-ID: <410815.rc2106346698@nixpkgs.nixlore.dev>
In-Reply-To: <410815.patch.a0e8a6b5c98b@nixpkgs.nixlore.dev>
References: <410815@nixpkgs.nixlore.dev> <410815.patch.a0e8a6b5c98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410815#discussion_r2106346698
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

Thank you.
I believe this is generally discouraged, anything in here will make it into the world readable nix store.

> `systemd.services.netdata.[..].LoadCredential = [ "NETDATA_CLAIM_TOKEN=<claimTokenFile> ]`

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20loadcredential&type=code

Did you have a look for this functionality? That way you could retain the `claimTokenFile` altogether.
