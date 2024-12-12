From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: fix startup failure
Date: Thu, 12 Dec 2024 18:09:41 +0000
Message-ID: <362218.c2539695526@nixpkgs.nixlore.dev>
In-Reply-To: <362218@nixpkgs.nixlore.dev>
References: <362218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362218#issuecomment-2539695526
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs kanidm test sets `security,pki.certificates` for both the kanidm server and the client. Without  [this line](https://github.com/NixOS/nixpkgs/blob/a9b2eb98cd6a8c52ea401f302bffb9e76d0cb05d/nixos/tests/kanidm.nix#L72) , the test fails. That makes sense since the cert is self-signed. 

In the test, I replaced the snake-oil cert with the LE-issued cert and key, and updated the domain name, and then the test also passes, even if both the server and client settings for `security,pki.certificates` are removed. This confirms that adding certs to `security.pki.certificates` is not required if the cert is issued by a trusted provider.

There's a key difference between the test envrionment and the kanidm service: the service runs under systemd, which has a more restricted runtime environment. From the command line, `curl https://idm.domain.com/status` works. That curl command only fails in the postStart script run by systemd.

Other things tried: `testssl.sh -S` inside the healthcheck script confirms that the cert is good and valid. `dig` confirms the correct dns server is used, and the idm.domain.com resolves correctly. Replaced curl with `wget -O -` and get the same error, confirming the issue is with the underlying openssl library, not curl itself.

With much trial-and-error, I found another way to make the health check pass: adding "/etc/ssl/certs" and "/etc/static/ssl/certs" (or "/etc/ssl" and "/etc/static/ssl") to `kanidm.serviceConfig.BindReadOnlyPaths`. These aren't mounted by default, but curl needs them to verify the CA signature and complete TLS negotiation. (btw, another systemd service in the same module, `kanidm-unixd.serviceConfig.BindReadonlyPaths` _does_ mount these two folders). 

My original proposed fix was to add `--cacert` to the curl command line, but an alternate fix would be to add those two folder mounts to the service configuration. That would make it more similar to the configuration of kanidm-unixd service. One reason I prefer the `--cacert` option is that it doesn't increase security attack surface - it tells curl about one file for use during a startup health check, whereas mounting the extra folders bypasses one of systemd's default protections for the entire lifetime of the service.

The kanidm server does have access to the cert. I wondered if the problem might be that the fullchain file created by certbot+LetsEncrypt contains the server cert and the LE intermediate cert, but not the CA cert (ISRG X1). I tried adding the CA cert to the end of fullchain.pem, but that doesn't change the failure mode, and one of the other fixes above is still required.

I still can't explain why the postStart script works for others, unless all others are doing one of the following:
  - setting `provision.enable = false` (which bypasses the postStart script entirely)
  - setting `provision.acceptInvalidCerts = true` (which adds the --insecure flag to curl)
  - using a different version of curl+openssl (other than curl 8.11.0 (x86_64-pc-linux-gnu) libcurl/8.11.0 OpenSSL/3.3.2 ...)
  - somehow mounting /etc for systemd, possibly with BindReadOnlyMounts, BindMounts, ExtensionDirectories, setting DynamicUser, etc. (unlikely unless intentionally overriding `config.systemd.services.kanidm`)
  - setting a host-wide environment variable that curl uses to find certs (`SSL_(something)`)

Can you please confirm none of the above apply to your use case, @adamcstephens or @Flakebi ?
