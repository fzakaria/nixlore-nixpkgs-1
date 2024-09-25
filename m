From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Wed, 25 Sep 2024 10:39:21 +0000
Message-ID: <339236.c2373719664@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2373719664
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanting to chime in here that it seems to be 301 being the issue here, I am facing something similar when attempting to build Semgrep.

```
+nix-store-export-outpath-oidc-s3 *failed* |        last 7 log lines:
+nix-store-export-outpath-oidc-s3 *failed* |        > exporting https://github.com/semgrep/semgrep.git (rev v1.89.0) into /nix/store/ibn8xawg0yjc8c49zg2xyf4630klgrv4-source
+nix-store-export-outpath-oidc-s3 *failed* |        > Initialized empty Git repository in /nix/store/ibn8xawg0yjc8c49zg2xyf4630klgrv4-source/.git/
+nix-store-export-outpath-oidc-s3 *failed* |        > fatal: unable to access 'https://github.com/semgrep/semgrep.git/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
+nix-store-export-outpath-oidc-s3 *failed* |        > fatal: unable to access 'https://github.com/semgrep/semgrep.git/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
+nix-store-export-outpath-oidc-s3 *failed* |        > fatal: unable to access 'https://github.com/semgrep/semgrep.git/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
+nix-store-export-outpath-oidc-s3 *failed* |        > fatal: unable to access 'https://github.com/semgrep/semgrep.git/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
+nix-store-export-outpath-oidc-s3 *failed* |        > Unable to checkout refs/tags/v1.89.0 from https://github.com/semgrep/semgrep.git.
+nix-store-export-outpath-oidc-s3 *failed* |        For full logs, run 'nix log /nix/store/mk81q6nzyzjhf7v9pvm2zcrx4q6wa73z-source.drv'.
+nix-store-export-outpath-oidc-s3 *failed* | error: 1 dependencies of derivation '/nix/store/7ly9ikhz0cbkpbhqgpsgfrxbs089lnn5-ocaml5.2.0-semgrep-core-1.89.0.drv' failed to build
```

Oddly enough was that other ocaml packages seem to build fine (also sourced from github) so I am not entirely sure what's wrong here.

EDIT: `curl https://github.com/semgrep/semgrep.git/` gives me a 301, on nix unstable
