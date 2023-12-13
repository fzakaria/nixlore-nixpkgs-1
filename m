From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: set StateDirectory if home is /var/lib/jenkins
Date: Wed, 13 Dec 2023 13:13:40 +0000
Message-ID: <272679.rc1425337680@nixpkgs.nixlore.dev>
In-Reply-To: <272679.patch.70808d0217b2@nixpkgs.nixlore.dev>
References: <272679@nixpkgs.nixlore.dev> <272679.patch.70808d0217b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272679#discussion_r1425337680
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
> @@ -236,6 +236,7 @@ in {
>  
>        serviceConfig = {
>          User = cfg.user;
> +        StateDirectory = mkIf(hasPrefix "/var/lib/jenkins" cfg.home) "jenkins";

```suggestion
        StateDirectory = mkIf (hasPrefix "/var/lib/jenkins" cfg.home) "jenkins";
```
