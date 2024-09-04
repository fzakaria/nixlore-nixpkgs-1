From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auditd: fix service ordering
Date: Wed, 04 Sep 2024 21:40:04 +0000
Message-ID: <339465.rc1744535662@nixpkgs.nixlore.dev>
In-Reply-To: <339465.rc1743425006@nixpkgs.nixlore.dev>
References: <339465@nixpkgs.nixlore.dev> <339465.rc1743425006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339465#discussion_r1744535662
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -1,18 +1,27 @@
> [...]
>      boot.kernelParams = [ "audit=1" ];
>  
>      environment.systemPackages = [ pkgs.audit ];
>  
>      systemd.services.auditd = {
>        description = "Linux Audit daemon";
>        wantedBy = [ "basic.target" ];
> +      wants = [

tmpfiles is pulled in by sysinit.target. By the time basic.target is started, tmpfiles should've already been pulled in. Then it should only be an ordering issue and thus only require `after`. Also compare the upstream service config: https://github.com/linux-audit/audit-userspace/blob/master/init.d/auditd.service.in#L19

In general it seems that auditd should probably be:

```nix
wantedBy = [ "sysinit.target" ];
before = [ "sysinit.target" ];
after = [ "systemd-tmpfiles-setup.service" ];
```
