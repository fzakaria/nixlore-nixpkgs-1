From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 15:18:17 +0000
Message-ID: <375328.rc1975584293@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975540121@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975540121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975584293
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,63 @@
> +{
> +  stdenv,
> +  fetchFromGitea,
> +  makeWrapper,
> +  writeShellApplication,
> +  python3Packages,
> +  openssl,

done.
ah yes I was playing with adding a selfsigned certificate (as VR headsets require SSL for sensor-access).
However, I couldn't really find an easy way to run it with twistd:

```
$ twistd -n web --listen "tcp:8080" --path /home/leon/projects/xrsh/xrsh -c server.crt
```

nor caddy (which would be easier as it selfsigns certs) :

```
$ caddy file-server --domain localhost -r /home/leon/projects/xrsh/xrsh --browse -l localhost:8080
2025/02/28 15:16:13.205 WARN    admin   admin endpoint disabled
2025/02/28 15:16:13.205 INFO    http.auto_https enabling automatic HTTP->HTTPS redirects        {"server_name": "static"}
2025/02/28 15:16:13.205 INFO    tls.cache.maintenance   started background certificate maintenance      {"cache": "0xc00042fc00"}
2025/02/28 15:16:13.215 WARN    tls     storage cleaning happened too recently; skipping for now        {"storage": "FileStorage:/tmp/caddy", "instance": "900718bc-22e3-44b8-a310-a60fad967c06", "try_again": "2025/03/01 15:16:13.215", "try_again_in": 86399.999999624}
2025/02/28 15:16:13.215 INFO    tls     finished cleaning storage units
2025/02/28 15:16:13.218 WARN    pki.ca.local    installing root certificate (you might be prompted for password)        {"path": "storage:pki/authorities/local/root.crt"}
2025/02/28 15:16:13.218 INFO    warning: "certutil" is not available, install "certutil" with "apt install libnss3-tools" or "yum install nss-tools" and try again
2025/02/28 15:16:13.218 INFO    define JAVA_HOME environment variable to use the Java trust
2025/02/28 15:16:13.218 ERROR   pki.ca.local    failed to install root certificate      {"error": "install is not supported on this system", "certificate_file": "storage:pki/authorities/local/root.crt"}
2025/02/28 15:16:13.218 INFO    http    enabling HTTP/3 listener        {"addr": "localhost:8080"}
2025/02/28 15:16:13.219 INFO    failed to sufficiently increase receive buffer size (was: 208 kiB, wanted: 2048 kiB, got: 416 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
2025/02/28 15:16:13.219 INFO    http.log        server running  {"name": "static", "protocols": ["h1", "h2", "h3"]}
2025/02/28 15:16:13.219 INFO    tls.cache.maintenance   stopped background certificate maintenance      {"cache": "0xc00042fc00"}
Error: loading new config: http app module: start: listening on localhost:80: listen tcp 127.0.0.1:80: bind: permission denied
```

I'll remove the openssl for now, but if there's any suggestions for launching SSL out of the box, that would be nice.

ps. Are there any nix functions for opening a webpage (`$(which xdg-open | kde-open | open) https://localhost:8080` e.g.)  in the launcher?
