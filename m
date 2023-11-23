From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/sudo-rs: cleanup
Date: Thu, 23 Nov 2023 16:26:16 +0000
Message-ID: <263471.rc1403581108@nixpkgs.nixlore.dev>
In-Reply-To: <263471.patch.bcc2d1238a1c@nixpkgs.nixlore.dev>
References: <263471@nixpkgs.nixlore.dev> <263471.patch.bcc2d1238a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263471#discussion_r1403581108
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
> @@ -208,6 +187,8 @@ in
>    ###### implementation
>  
>    config = mkIf cfg.enable {
> +    security.sudo.enable = mkDefault false;

is there an assertion that throws if both sudo and sudo-rs are enabled?
