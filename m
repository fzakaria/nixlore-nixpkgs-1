From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/sudo-rs: cleanup
Date: Sat, 25 Nov 2023 14:03:32 +0000
Message-ID: <263471.rc1405039430@nixpkgs.nixlore.dev>
In-Reply-To: <263471.rc1403581108@nixpkgs.nixlore.dev>
References: <263471@nixpkgs.nixlore.dev> <263471.rc1403581108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263471#discussion_r1405039430
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
> @@ -208,6 +187,8 @@ in
>    ###### implementation
>  
>    config = mkIf cfg.enable {
> +    security.sudo.enable = mkDefault false;

Not in the modules themselves, but they will have conflicting definitions of `security.wrappers.sudo` etc. so it's impossible to have them both enabled.

I can add an assertion though, as the error message would be more helpful.
