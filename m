From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: reduce closure size when using extra components
Date: Sat, 11 May 2024 08:12:33 +0000
Message-ID: <297933.c2105628715@nixpkgs.nixlore.dev>
In-Reply-To: <297933@nixpkgs.nixlore.dev>
References: <297933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297933#issuecomment-2105628715
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried testing this by checking our your pr and building:

```
nix-repl> g=google-cloud-sdk.withExtraComponents ([google-cloud-sdk.components.cloud-build-local])

nix-repl> :b g
error: builder for '/nix/store/d6r05kninmvkxppv1g1lm56y412f0lf3-google-cloud-sdk-467.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > pystrtod.h: /nix/store/4z8xxkagzdgjdspdjaymynv38j072dq1-google-cloud-sdk-467.0.0/google-cloud-sdk/platform/bundledpythonunix/include/python3.11/pystrtod.h
       > /nix/store/8ddmj0nzcrg4xhacwrbn3q4sacffs1va-gcloud-deps-linux-x86_64-2021.04.16/google-cloud-sdk/.install:
       > gcloud-deps-linux-x86_64.snapshot.json: /nix/store/4z8xxkagzdgjdspdjaymynv38j072dq1-google-cloud-sdk-467.0.0/google-cloud-sdk/.install/gcloud-deps-linux-x86_64.snapshot.json
       > WARNING: Could not setup log file in /homeless-shelter/.config/gcloud/logs, (Error: Could not create directory [/homeless-shelter/.config/gcloud/logs/2024.05.11]: Permission denied.
       >
       > Please verify that you have permissions to write to the parent directory..
       > The configuration directory may not be writable. To learn more, see https://cloud.google.com/sdk/docs/configurations#creating_a_configuration
       >
       > Your current Google Cloud CLI version is: 467.0.0
       > Failed to install component 'cloud-build-local'
       For full logs, run 'nix log /nix/store/d6r05kninmvkxppv1g1lm56y412f0lf3-google-cloud-sdk-467.0.0.drv'.
```

^^ this succeeds in master
