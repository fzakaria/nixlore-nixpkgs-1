From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 01:18:41 +0000
Message-ID: <383282.rc1966372150@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1965560175@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1965560175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966372150
X-GitHub-Login: toastal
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

These should work iff there are self-signed certs… code copied from the Nginx systemd unit
