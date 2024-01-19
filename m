From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-osd-device-activation: a systemd service to trigger underlying LVM device activation
Date: Fri, 19 Jan 2024 11:04:49 +0000
Message-ID: <281924.rc1458807039@nixpkgs.nixlore.dev>
In-Reply-To: <281924.patch.68746bebb733@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev> <281924.patch.68746bebb733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924#discussion_r1458807039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -56,6 +56,31 @@ let
> [...]
> +      {
> +        enable = true;
> +        description = "Ceph OSD activation service";
> +        after = [ "network-online.target" "time-sync.target" "ceph-mon.target" ];
> +        wants = [ "network-online.target" "time-sync.target" ];
> +        path = with pkgs; [ lvm2 util-linux ];
> +        serviceConfig = {
> +          Environment = "CLUSTER=${clusterName}";

```suggestion
  osdActivationService."ceph-osd-device-activation" = {
    enable = true;
    description = "Ceph OSD activation service";
    after = [ "network-online.target" "time-sync.target" "ceph-mon.target" ];
    wants = [ "network-online.target" "time-sync.target" ];
    path = with pkgs; [ lvm2 util-linux ];
    serviceConfig = {
      Environment = "CLUSTER=${cfg.global.clusterName}";
```
