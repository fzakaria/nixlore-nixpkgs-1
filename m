From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: reduce closure size when using extra components
Date: Mon, 13 May 2024 07:58:29 +0000
Message-ID: <297933.c2106897740@nixpkgs.nixlore.dev>
In-Reply-To: <297933@nixpkgs.nixlore.dev>
References: <297933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297933#issuecomment-2106897740
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some further experimentation, I created a build with all the components, drilling down until I had a list with plugins that actually built on my system (Linux). Then I came up with this list:

```
nix build --print-build-logs --impure --expr 'let pkgs = import ./. {}; in pkgs.google-cloud-sdk.withExtraComponents (with pkgs.google-cloud-sdk.components; [anthos-auth anthoscli app-engine-go app-engine-grpc app-engine-java app-engine-python app-engine-python-extras appctl bigtable cbt cloud-build-local cloud-datastore-emulator cloud-firestore-emulator cloud-run-proxy cloud-spanner-emulator cloud_sql_proxy config-connector docker-credential-gcr enterprise-certificate-proxy gcloud-crc32c gcloud-man-pages gke-gcloud-auth-plugin harbourbridge istioctl kpt kubectl kubectl-oidc kustomize local-extract log-streaming minikube nomos package-go-module pkg pubsub-emulator skaffold spanner-migration-tool terraform-tools])'
```

Out of these I had to remove these to get it to pass the install check:
- anthoscli
- app-engine-grpc
- cloud-build-local
- gcloud-man-pages
- gcloud-man-pages-nix
- istioctl

Removing these it worked, however `istioctl` stood out to me since it was part of `gcloud components list`. However, it is not part of `gcloud components list --only-local-state` (what?). However on my system the `gcloud components list` fails inside Nix due to it wanting Network access. Not sure how it worked before.

Another curious thing here is, is `gcloud-man-pages` and `gcloud-man-pages-nix`, are they proper components? Perhaps we need to support "non-official" components...
