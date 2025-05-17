From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Google Authenticator 2FA support over XRDP
Date: Sat, 17 May 2025 20:43:44 +0000
Message-ID: <407736.rc2094205913@nixpkgs.nixlore.dev>
In-Reply-To: <407736.rc2094200521@nixpkgs.nixlore.dev>
References: <407736@nixpkgs.nixlore.dev> <407736.rc2094200521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407736#discussion_r2094205913
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1048,6 +1057,8 @@ let
>                        modulePath = "${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so";
>                        settings = {
>                          no_increment_hotp = true;
> +                        forward_pass = cfg.forwardPass;
> +                        nullok = cfg.allowNullPassword;

Fixed. Added as `allowNullOTP`.
