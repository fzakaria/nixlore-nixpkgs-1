From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Mon, 28 Apr 2025 10:49:43 +0000
Message-ID: <388735.rc2063408098@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.a7a65d53a2e2@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.a7a65d53a2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2063408098
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  # The source repository contains no test
> +  doCheck = false;
> +
> +  # Importing requires a GPU, else the following error is raised:
> +  # NotImplementedError: Unsloth: No NVIDIA GPU found? Unsloth currently only supports GPUs!
> +  # pythonImportsCheck = [
> +  #   "unsloth"
> +  # ];

```suggestion
  # Importing requires a GPU, else the following error is raised:
  # NotImplementedError: Unsloth: No NVIDIA GPU found? Unsloth currently only supports GPUs!
  dontUsePythonImportsCheck = true;
```
