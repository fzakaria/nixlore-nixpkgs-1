From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 07:09:04 +0000
Message-ID: <383282.rc1966461166@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1966414560@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1966414560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966461166
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -258,6 +384,67 @@ in
> [...]
> +        after = tlsServices;
> +        unitConfig = {
> +          ConditionPathExists = lib.optionals (tlsServices != [ ]) (
> +            map (certName: "${certs.${certName}.directory}/fullchain.pem") certNames.all
> +          );
> +          # Disable rate limiting for this, since it may be triggered quickly
> +          # a bunch of times if a lot of certificates are renewed in quick
> +          # succession. Unlike NGINX, it seems a restart is needed over a

The `$MAINPID` was not found. So I tried to make & then point to a PIDFile. But this led back to the same issue as the self-signed cert. I had found an example in the upstream project of someone doing a systemd restart in the same manner (meaning kill + `$MAINPID`), however, on restart, we didn’t get the new TLS certificate states. The broken reload worked since H2O crashed & restarted. Something about the reload is odd… like it needs a poke to update those certificates. I didn’t see like a `dbus` way to announce a reload or any other way to talk to the server.

I can try to look more later, but I need a nap after the night train didn’t afford me enough sleep.
