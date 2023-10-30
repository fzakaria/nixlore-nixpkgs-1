From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: 2.53.0 -> 2.53.1, dependency cleanup
Date: Mon, 30 Oct 2023 01:23:14 +0000
Message-ID: <263909.rc1375578408@nixpkgs.nixlore.dev>
In-Reply-To: <263909.rc1375555263@nixpkgs.nixlore.dev>
References: <263909@nixpkgs.nixlore.dev> <263909.rc1375555263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263909#discussion_r1375578408
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -204,370 +126,50 @@ let
> [...]
> -
>        azure-mgmt-eventhub = overrideAzureMgmtPackage super.azure-mgmt-eventhub "10.1.0" "zip"
>          "sha256-MZqhSBkwypvEefhoEWEPsBUFidWYD7qAX6edcBDDSSA=";
>  
> -      azure-mgmt-keyvault = overrideAzureMgmtPackage super.azure-mgmt-keyvault "10.2.2" "zip"
> -        "sha256-LG6oMTZepgT87KdJrwCpc4ZYEclUsEAHUitZrxFCkL4=";
> -
> -      azure-mgmt-cdn = overrideAzureMgmtPackage super.azure-mgmt-cdn "12.0.0" "zip"

Latest version seems to fail, with the same error, only the 12.0.0 (13.0.0 and 12.1b0 fails) works well according to my tests : 
```

[nix-shell:~/.cache/nixpkgs-review/pr-263909-2/nixpkgs]$ /nix/store/rzl0d84mmdwl18bsi8nl4qrjwj18kci5-python3.11-azure-cli-2.53.1/bin/az self-test
This command has been deprecated and will be removed in a future release.
Running CLI self-test.

Loading all commands and arguments...
Commands loaded OK.

Retrieving all help...
Help loaded OK.

CLI self-test completed: OK
```
