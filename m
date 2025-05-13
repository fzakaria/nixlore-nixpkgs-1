From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use cacert in Nextcloud
Date: Tue, 13 May 2025 10:19:39 +0000
Message-ID: <406252.rc2086467517@nixpkgs.nixlore.dev>
In-Reply-To: <406252.r2836092011@nixpkgs.nixlore.dev>
References: <406252@nixpkgs.nixlore.dev> <406252.r2836092011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406252#discussion_r2086467517
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -111,7 +119,12 @@ in
>        # P11-Kit trust source.
>        environment.etc."ssl/trust-source".source = "${cacertPackage.p11kit}/etc/ssl/trust-source";
>      })
> -    { security.pki.caBundle = caBundle; }
> +    {
> +      security.pki = {
> +        inherit cacertPackage;
> +        inherit caBundle;

(nit) you can also do `inherit cacertPackage caBundle;`.
Normally, I wouldn't point out such things, but there's another remark, so a second iteration is necessary anyways.
