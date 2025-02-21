From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Fri, 21 Feb 2025 14:25:20 +0000
Message-ID: <383282.rc1965560175@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1965560175
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -203,12 +322,18 @@ in
> [...]
>        description = "H2O web server service";
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "network.target" ];
> +      # Since H2O will be hosting the challenges, H2O must be started
> +      before = builtins.map (certName: "acme-${certName}.service") certNames.dependent;
> +      after =
> +        [ "network.target" ]
> +        ++ builtins.map (certName: "acme-selfsigned-${certName}.service") certNames.all

I'm surprised to hear there is a `acme-selfsigned-${certName}` for the "dependent" certs. Why generate self signed certs when the goal is to get them via ACME? Is this perhaps a bug? (This seems potentially related to the test failure you describe below)
