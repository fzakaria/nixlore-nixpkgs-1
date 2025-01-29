From: "kittydoor" <kittydoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: gcloud alpha interactive fails with no module named 'grpc'
Date: Wed, 29 Jan 2025 17:28:44 +0000
Message-ID: <377779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377779
X-GitHub-Login: kittydoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm installing `gcloud` via the below packages configuration

```
(google-cloud-sdk.withExtraComponents (
  with google-cloud-sdk.components;
  [
    gke-gcloud-auth-plugin
    config-connector
    local-extract
  ]
))
```

When running `gcloud alpha interactive` I get the below issue.

```sh
Generating the gcloud CLI and caching in [/home/kitty/.config/gcloud/cli/gcloud.json]...failed.
ERROR: gcloud failed to load (gcloud.alpha.run.worker-pools.delete): Problem loading gcloud.alpha.run.worker-pools.delete: No module named 'grpc'.

This usually indicates corruption in your gcloud installation or problems with your Python interpreter.

Please verify that the following is the path to a working Python 3.8+ executable:
    /nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python
If it is not, please set the CLOUDSDK_PYTHON environment variable to point to a working Python 3.8+ executable.

If you are still experiencing problems, please run the following command to reinstall:
    $ gcloud components reinstall

If that command fails, please reinstall the Google Cloud CLI using the instructions here:
    https://cloud.google.com/sdk/
```

I suspect this might have to do with a package missing from the environment in which gcloud is installed. Closest I was able to get to what change might be required is here: https://github.com/NixOS/nixpkgs/blob/32dd05c15752b3b1757f7b8f8fe3488130a339bf/pkgs/tools/admin/google-cloud-sdk/default.nix#L24-L35

I'm busy at the moment (coincidentally, with some GCP related work) so I will try to come back to this later. However, please let me know if you can find a simple solution (perhaps as simple as add "grpc" to the packages and cross your fingers), or if you think I might be going completely the wrong direction.

Disclaimer: I'm still pretty new to NixOS, or rather, NixOS is rather complex so I think I'll be new to it for a long time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377779
