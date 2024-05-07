From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix installing extensions externally
Date: Tue, 07 May 2024 20:40:52 +0000
Message-ID: <309672.c2099271710@nixpkgs.nixlore.dev>
In-Reply-To: <309672@nixpkgs.nixlore.dev>
References: <309672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309672#issuecomment-2099271710
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick feedback @katexochen! I made those changes and validated that it works as intended:

```
palmier % nix build .#azure-cli
warning: Git tree '/home/impl/p/projects/nix/nixpkgs' is dirty

palmier % ./result/bin/az extension add --name ssh
Default enabled including preview versions for extension installation now. Disabled in May 2024. Use '--allow-preview true' to enable it specifically if needed. Use '--allow-preview false' to install stable version only. 
An error occurred. Pip failed with status code 1. Use --debug for more information.

palmier % nix build "$(nix eval .#azure-cli --raw --apply 'azure-cli: (azure-cli.override { withImmutableConfig = false; }).drvPath')^*"
warning: Git tree '/home/impl/p/projects/nix/nixpkgs' is dirty

palmier % ./result/bin/az extension add --name ssh
Default enabled including preview versions for extension installation now. Disabled in May 2024. Use '--allow-preview true' to enable it specifically if needed. Use '--allow-preview false' to install stable version only. 

palmier % ./result/bin/az ssh --help

Group
    az ssh : SSH into resources (Azure VMs, Arc servers, etc) using AAD issued openssh certificates.
        SSH into Arc-enabled servers without requiring a public IP address or SSH into Azure Virtual
        Machines. AAD issued openssh certificates for authentication currently only supported for
        Linux.

Commands:
    arc    : SSH into Azure Arc Servers.
    cert   : Create an SSH RSA certificate signed by AAD.
    config : Create an SSH config for resources (Azure VMs, Arc Servers, etc) which can then be used
             by clients that support OpenSSH configs and certificates.
    vm     : SSH into Azure VMs or Arc Servers.

To search AI knowledge base for examples, use: az find "az ssh"
```
