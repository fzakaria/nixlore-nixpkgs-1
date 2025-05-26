From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix claiming of instance
Date: Mon, 26 May 2025 00:34:51 +0000
Message-ID: <410815.rc2106357340@nixpkgs.nixlore.dev>
In-Reply-To: <410815.rc2106346698@nixpkgs.nixlore.dev>
References: <410815@nixpkgs.nixlore.dev> <410815.rc2106346698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410815#discussion_r2106357340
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

OK now it made click, sorry for the spam.

From the section of https://systemd.io/CREDENTIALS/
```
LoadCredential=foobar:/etc/myfoobarcredential.txt
Environment=FOOBARPATH=%d/foobar
```

>  In addition to the `$CREDENTIALS_DIRECTORY` environment variable passed to the service processes the `%d` specifier in unit files resolves to the service’s credential directory.

So in nix that would be retaining from before your commit:

```nix
          LoadCredential = [
            "netdata_claim_token:${cfg.claimTokenFile}"
          ];
```

and then adding

```nix
Environment = { NETDATA_CLAIM_TOKEN = "%d/netdata_claim_token" };
```
