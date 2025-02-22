From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 04:38:06 +0000
Message-ID: <383282.rc1966434027@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1966414560@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1966414560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966434027
X-GitHub-Login: jfly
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

Interesting. I see that `MAINPID` is set if you ensure that h2o is the main process (right now it's bash):

```diff
b/nixos/modules/services/web-servers/h2o/default.nix
index ef25777352cc..f5bc435ea8d7 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -381,7 +381,7 @@ in
             ];
         in
         ''
-          ${lib.getExe cfg.package} ${lib.strings.escapeShellArgs args}
+          exec ${lib.getExe cfg.package} ${lib.strings.escapeShellArgs args}
         '';
     };
```

I don't know *why* this is the case, though. Regardless, it is desirable for h2o to be the main process though, so signals get sent to it, rather than an (unnecessary) bash process.

With this diff, I can successfully do a reload:

```
$ systemctl reload h2o -l
caclienth2o # [  358.583313] systemd[1]: Reloading H2O HTTP server...
caclienth2o # [  358.614469] h2o-start[1022]: received HUP, spawning a new worker
caclienth2o # [  358.615626] h2o-start[1022]: starting new worker 1081
caclienth2o # [  358.616651] systemd[1]: Reloaded H2O HTTP server.
caclienth2o # [  358.632255] h2o-start[1081]: [INFO] raised RLIMIT_NOFILE to 524288
caclienth2o # [  358.634494] h2o-start[1081]: h2o server (pid:1081) is ready to serve requests with 1 threads
caclienth2o # [  358.717915] h2o-start[1092]: fetch-ocsp-response (using OpenSSL 3.4.1 11 Feb 2025 (Library: OpenSSL 3.4.1 11 Feb 2025))
caclienth2o # [  358.719217] h2o-start[1089]: fetch-ocsp-response (using OpenSSL 3.4.1 11 Feb 2025 (Library: OpenSSL 3.4.1 11 Feb 2025))
caclienth2o # [  358.752069] h2o-start[1089]: failed to extract ocsp URI from /tmp/wjxbwWVpBC/cert.crt
caclienth2o # [  358.752866] h2o-start[1092]: failed to extract ocsp URI from /tmp/CaJAMHO45F/cert.crt
caclienth2o # [  358.759943] h2o-start[1081]: [OCSP Stapling] disabled for certificate file:/var/lib/acme/caclienth2o/fullchain.pem
caclienth2o # [  358.760923] h2o-start[1081]: [OCSP Stapling] disabled for certificate file:/var/lib/acme/caclienth2o/fullchain.pem
caclienth2o # [  359.616600] h2o-start[1022]: new worker is now running, sending TERM to old workers:1058
caclienth2o # [  359.620407] h2o-start[1022]: killing old workers
caclienth2o # [  359.622615] h2o-start[1058]: received SIGTERM, gracefully shutting down
caclienth2o # [  359.624953] h2o-start[1022]: old worker 1058 died, status:0
$
```

Should we be concerned about the "failed to extract ocsp URI from /tmp/wjxbwWVpBC/cert.crt" messages?
