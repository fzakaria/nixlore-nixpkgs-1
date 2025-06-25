From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix gcloud alpha/beta commands
Date: Wed, 25 Jun 2025 03:31:53 +0000
Message-ID: <419676.c3002814357@nixpkgs.nixlore.dev>
In-Reply-To: <419676@nixpkgs.nixlore.dev>
References: <419676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419676#issuecomment-3002814357
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
# Confirm the issue exists
$ gcloud beta interactive
Generating the gcloud CLI and caching in [/home/ryan/.config/gcloud/cli/gcloud.json]...failed.
ERROR: gcloud failed to load (gcloud.alpha.run.worker-pools.deploy): Problem loading gcloud.alpha.run.worker-pools.deploy: No module named 'grpc'.

This usually indicates corruption in your gcloud installation or problems with your Python interpreter.

Please verify that the following is the path to a working Python 3.8+ executable:
    /nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/bin/python
If it is not, please set the CLOUDSDK_PYTHON environment variable to point to a working Python 3.8+ executable.

# Check the issue fixed by this PR
$ nix shell nixpkgs/cdd4e5b4f8aacff5120b8f6704f2b12dbd7ff7fe#google-cloud-sdk

$ gcloud beta interactive
Generating the gcloud CLI and caching in [/home/ryan/.config/gcloud/cli/gcloud.json]...done.
Welcome to the gcloud interactive shell environment.

    Tips:

      ▪ start by typing commands to get auto-suggestions and inline help
      ▪ use tab, up-arrow, or down-arrow to navigate completion dropdowns
      ▪ use space or / to accept the highlighted dropdown item
      ▪ run gcloud <alpha|beta> interactive --help for more info

    Run $ gcloud feedback to report bugs or request new features.
```
