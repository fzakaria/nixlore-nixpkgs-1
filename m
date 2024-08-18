From: "adtyars" <adtyars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM provides a fingerprint login even if it's disabled via security.pam.services.login.fprintAuth
Date: Sun, 18 Aug 2024 21:39:39 +0000
Message-ID: <335681.c2295403584@nixpkgs.nixlore.dev>
In-Reply-To: <335681@nixpkgs.nixlore.dev>
References: <335681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335681#issuecomment-2295403584
X-GitHub-Login: adtyars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is because of this PR https://github.com/NixOS/nixpkgs/pull/321591/ from @JohnRTitor .
In particular due to https://github.com/NixOS/nixpkgs/blob/a0d6390cb3e82062a35d0288979c45756e481f60/nixos/modules/services/x11/display-managers/gdm.nix#L330-L332.               
I'm guessing this enables gdm-fingerprint `mkIf config.services.fprintd.enable`, i.e, it unconditionally enabled gdm-fingerprint if fprintd is enabled without considering additional cases where `login.fprintAuth` is false.                 
That also probably explains why this is present with other display managers maybe?
