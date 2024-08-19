From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM provides a fingerprint login even if it's disabled via security.pam.services.login.fprintAuth
Date: Mon, 19 Aug 2024 04:46:23 +0000
Message-ID: <335681.c2295660092@nixpkgs.nixlore.dev>
In-Reply-To: <335681@nixpkgs.nixlore.dev>
References: <335681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335681#issuecomment-2295660092
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`config.security.pam.services.login.fprintAuth` does not control whether GDM fingerprint login enabled for GDM. 
https://github.com/NixOS/nixpkgs/blob/67c501fcd095bbbc08372ec23d7b61c13b3d86c8/nixos/modules/services/x11/display-managers/gdm.nix#L330

In fact is already disabled as it would cause issues for fingerprint login, GDM implements it differently.

I believe you can disable it by setting the `gdm-fingerprint` pam config to a empty string.

```nix
security.pam.services.gdm-fingerprint.text = lib.mkForce "";
```
