From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Tue, 17 Dec 2024 16:27:40 +0000
Message-ID: <365854.rc1888838435@nixpkgs.nixlore.dev>
In-Reply-To: <365854.rc1888811118@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.rc1888811118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1888838435
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -59,6 +59,26 @@ in
>  
>      environment.systemPackages = [ cfg.package ];
>  
> +    security.pam.services.vmtoolsd = {
> +      text = ''
> +        # Account management.
> +        account required ${pkgs.pam}/lib/security/pam_unix.so

You can check on your side all files in /etc/pam.d have /nix/store/

For example passwd : 

```
cat /etc/pam.d/passwd
# Account management.
account required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_unix.so # unix (order 10900)

# Authentication management.
auth sufficient /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11600)
auth required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_deny.so # deny (order 12400)

# Password management.
password sufficient /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_unix.so # unix (order 10200)
session required /nix/store/fgdhjn2n5gj6gb4szz20kvkibg9qih1b-linux-pam-1.6.1/lib/security/pam_limits.so conf=/nix/store/2sj4krpwpmbff9qbxg36pzj3n1v166sq-limits.conf # limits (order 12200)
```
