From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: reduce closure size when using extra components
Date: Mon, 13 May 2024 07:21:25 +0000
Message-ID: <297933.c2106833610@nixpkgs.nixlore.dev>
In-Reply-To: <297933@nixpkgs.nixlore.dev>
References: <297933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297933#issuecomment-2106833610
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, so investigating a bit further, the issue is that it is not part of the available components:
>
> ```
> $ ./result/bin/gcloud components list
> 
> Your current Google Cloud CLI version is: 467.0.0
> The latest available version is: 475.0.0
> 
> ┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
> │                                                     Components                                                     │
> ├──────────────────┬──────────────────────────────────────────────────────┬──────────────────────────────┬───────────┤
> │      Status      │                         Name                         │              ID              │    Size   │
> ├──────────────────┼──────────────────────────────────────────────────────┼──────────────────────────────┼───────────┤
> │ Update Available │ BigQuery Command Line Tool                           │ bq                           │   1.7 MiB │
> │ Update Available │ Google Cloud CLI Core Libraries                      │ core                         │  18.5 MiB │
> │ Update Available │ gcloud Alpha Commands                                │ alpha                        │   < 1 MiB │
> │ Update Available │ gcloud Beta Commands                                 │ beta                         │   < 1 MiB │
> │ Not Installed    │ App Engine Go Extensions                             │ app-engine-go                │   4.7 MiB │
> │ Not Installed    │ Appctl                                               │ appctl                       │  21.0 MiB │
> │ Not Installed    │ Artifact Registry Go Module Package Helper           │ package-go-module            │   < 1 MiB │
> │ Not Installed    │ Cloud Bigtable Command Line Tool                     │ cbt                          │  17.3 MiB │
> │ Not Installed    │ Cloud Bigtable Emulator                              │ bigtable                     │   7.3 MiB │
> │ Not Installed    │ Cloud Datastore Emulator                             │ cloud-datastore-emulator     │  36.2 MiB │
> │ Not Installed    │ Cloud Firestore Emulator                             │ cloud-firestore-emulator     │  45.1 MiB │
> │ Not Installed    │ Cloud Pub/Sub Emulator                               │ pubsub-emulator              │  63.7 MiB │
> │ Not Installed    │ Cloud Run Proxy                                      │ cloud-run-proxy              │  13.3 MiB │
> │ Not Installed    │ Cloud SQL Proxy v2                                   │ cloud-sql-proxy              │  13.8 MiB │
> │ Not Installed    │ Cloud Spanner Emulator                               │ cloud-spanner-emulator       │  36.5 MiB │
> │ Not Installed    │ Cloud Spanner Migration Tool                         │ harbourbridge                │  20.9 MiB │
> │ Not Installed    │ Google Container Registry's Docker credential helper │ docker-credential-gcr        │   1.8 MiB │
> │ Not Installed    │ Kustomize                                            │ kustomize                    │   4.3 MiB │
> │ Not Installed    │ Log Streaming                                        │ log-streaming                │  13.9 MiB │
> │ Not Installed    │ Minikube                                             │ minikube                     │  35.4 MiB │
> │ Not Installed    │ Nomos CLI                                            │ nomos                        │  28.7 MiB │
> │ Not Installed    │ On-Demand Scanning API extraction helper             │ local-extract                │  14.4 MiB │
> │ Not Installed    │ Skaffold                                             │ skaffold                     │  24.1 MiB │
> │ Not Installed    │ Spanner migration tool                               │ spanner-migration-tool       │  23.5 MiB │
> │ Not Installed    │ Terraform Tools                                      │ terraform-tools              │  66.1 MiB │
> │ Not Installed    │ anthos-auth                                          │ anthos-auth                  │  22.0 MiB │
> │ Not Installed    │ config-connector                                     │ config-connector             │  56.7 MiB │
> │ Not Installed    │ enterprise-certificate-proxy                         │ enterprise-certificate-proxy │   8.6 MiB │
> │ Not Installed    │ gcloud app Java Extensions                           │ app-engine-java              │ 126.2 MiB │
> │ Not Installed    │ gcloud app Python Extensions                         │ app-engine-python            │   5.0 MiB │
> │ Not Installed    │ gcloud app Python Extensions (Extra Libraries)       │ app-engine-python-extras     │   < 1 MiB │
> │ Not Installed    │ gke-gcloud-auth-plugin                               │ gke-gcloud-auth-plugin       │   7.9 MiB │
> │ Not Installed    │ istioctl                                             │ istioctl                     │  24.0 MiB │
> │ Not Installed    │ kpt                                                  │ kpt                          │  14.4 MiB │
> │ Not Installed    │ kubectl                                              │ kubectl                      │   < 1 MiB │
> │ Not Installed    │ kubectl-oidc                                         │ kubectl-oidc                 │  22.0 MiB │
> │ Not Installed    │ pkg                                                  │ pkg                          │           │
> │ Installed        │ Bundled Python 3.11                                  │ bundled-python3-unix         │  74.9 MiB │
> │ Installed        │ Cloud Storage Command Line Tool                      │ gsutil                       │  11.3 MiB │
> │ Installed        │ Google Cloud CRC32C Hash Tool                        │ gcloud-crc32c                │   1.2 MiB │
> └──────────────────┴──────────────────────────────────────────────────────┴──────────────────────────────┴───────────┘
> ```
>
> I guess this is due to the plugin not being maintained anymore https://github.com/GoogleCloudPlatform/cloud-build-local since 4 years ago.
>
> The reason why it worked before was that it did a double negative check, so it grepped for the plugin and then ensured the state was not `Not installed`. So it worked out fine for plugins that didn't occur in the list. With my changes and the switch to `--only-local-state` it only lists the installed components and then I grep to ensure the component is installed. Now it doesn't work for components that are not listed, since I explicitly require them to be there if you installed them.
>
> So cloud-build-local actually gets successfully installed, it is just that components list doesn't know about it...
>
> ```
> $ ./result/bin/cloud-build-local --help
>   -bind-mount-source
>     	Bind mounts the source directory under /workspace rather  than copying its contents into /workspace. It is an error to use this flag with --noSource
>   -config string
>     	File path of the config file (default "cloudbuild.yaml")
>   -dryrun
>     	Lints the config file and prints but does not run the commands; Local Builder runs the commands only when dryrun is set to false (default true)
>   -help
>     	Prints the help message
>   -no-source
>     	Prevents Local Builder from using source for this build
>   -push
>     	Pushes the images to the registry
>   -substitutions string
>     	key=value pairs where the key is already defined in the build request; separate multiple substitutions with a comma, for example: _FOO=bar,_BAZ=baz
>   -version
>     	Prints the local builder version
>   -write-workspace string
>     	Copies the workspace directory to this host directory
> ```
>
> Not sure what to do about this...

Good digging. I just took the module example from https://github.com/NixOS/nixpkgs/issues/99280 when testing. Imo it's ok to only install supported components, what do you think @xlambein ?
