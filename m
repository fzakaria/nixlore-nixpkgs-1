From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auditd: fix service ordering
Date: Wed, 04 Sep 2024 09:52:30 +0000
Message-ID: <339465.rc1743425006@nixpkgs.nixlore.dev>
In-Reply-To: <339465.patch.38d73e0c07d3@nixpkgs.nixlore.dev>
References: <339465@nixpkgs.nixlore.dev> <339465.patch.38d73e0c07d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339465#discussion_r1743425006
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

We shouldn't need `wants` here. Setting only `after` should be enough.
