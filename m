From: "Whovian9369" <Whovian9369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-horizon-client: `entryPointURL` in `update.sh` broken after 06 May, 2024.
Date: Sun, 02 Jun 2024 04:19:05 +0000
Message-ID: <316600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316600
X-GitHub-Login: Whovian9369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`entryPointURL` variable in [`update.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/remote/vmware-horizon-client/update.sh) broken after 06 May, 2024. Loading that URL shows webpage with the following message:
> Starting **approximately Sunday, May 5, 2024, at 7:30 p.m. (PDT)**, VMware customers should use the [Broadcom Support Portal](https://support.broadcom.com/) for all of their self-service licensing and support needs.  
> 
> If you are an End User Computing (EUC) customer, please refer to this [knowledge base article](https://kb.vmware.com/s/article/97841) for information regarding system and tool migration to EUC hosted systems.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to value of [`entryPointURL`] in web browser.
2. See previously mentioned error message, telling user to instead go to Broadcom Support Portal.

[`entryPointURL`]: https://customerconnect.vmware.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=desktop_end_user_computing&product=vmware_horizon_clients&version=horizon_8&dlgType=PRODUCT_BINARY

### Expected behavior
URL to present JSON data that is able to be parsed.

### Additional context
Broadcom has recently (on 06 May, 2024) shut down and migrated "all VMware Support portals (VMware Customer Connect, etc.) and related services, tools, and assets" to the Broadcom Support Portal
More information can be found on [Broadcom's official "VMware to Broadcom Support Frequently Asked Questions" page.](https://knowledge.broadcom.com/external/article/278681/vmware-to-broadcom-support-frequently-as.html)

Unfortunately, I am not aware of a replacement URL that is able to be used for this purpose.

### Notify maintainers
There are no active maintainers for this package, though I will notify @buckley310 .

### Metadata
NixOS environment in use is a NixOS WSL2 instance, with instances of 24.11 codename "Vicuña" changed to "Vicuna" via configuration to work around https://github.com/NixOS/nixpkgs/issues/315574 so I am able to use `dotnet` tooling. 
As well, `$ nix-channel --list` reports no user channels despite what below `nix-info -m` output claims. 

```console
$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20240527.9ca3f64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-beta.1-lixpre20240506-b6799ab`
 - channels(whovian): `"home-manager-23.05.tar.gz"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/b2xy0gk6sd3fc8zamarfzach5f3wpkvi-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316600
