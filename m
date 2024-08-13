From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Updating azure-cli extensions and extension version numbers
Date: Tue, 13 Aug 2024 15:22:34 +0000
Message-ID: <334410.rc1715492747@nixpkgs.nixlore.dev>
In-Reply-To: <334410.patch.1427934dea7c@nixpkgs.nixlore.dev>
References: <334410@nixpkgs.nixlore.dev> <334410.patch.1427934dea7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334410#discussion_r1715492747
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/extensions-generated.nix b/pkgs/tools/admin/azure-cli/extensions-generated.nix
> @@ -839,6 +839,13 @@
>      sha256 = "ab19142c9a2e06190b6dac272d8cf29e179c9e283f965f8e3a4d29275b847ce5";
>      description = "Microsoft Azure Command-Line Tools SiteRecovery Extension";
>    };
> +  ssh = mkAzExtension rec {
> +    pname = "ssh";
> +    version = "1.1.3";

Thanks for this PR! How did you choose `2.26.0` as the version to use in the `query-extension-index.sh` script? I think 2.60.0 is the latest CLI version included in nixpkgs. This is probably why `1.1.3` is the version for the ssh extension is chosen, and not 2.0.5: https://github.com/Azure/azure-cli-extensions/blob/main/src/ssh/setup.py#L10
