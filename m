From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auditd: fix service ordering
Date: Thu, 05 Sep 2024 08:10:40 +0000
Message-ID: <339465.rc1745010516@nixpkgs.nixlore.dev>
In-Reply-To: <339465.rc1743425006@nixpkgs.nixlore.dev>
References: <339465@nixpkgs.nixlore.dev> <339465.rc1743425006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339465#discussion_r1745010516
X-GitHub-Login: r-vdp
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

Done. There's a couple of other things that we might want to take from the upstream unit then, but I'll do that as a separate PR.
