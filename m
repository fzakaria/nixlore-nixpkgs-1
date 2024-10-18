From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ntpd: cleanup; add tests
Date: Fri, 18 Oct 2024 22:32:40 +0000
Message-ID: <349633.rc1807069585@nixpkgs.nixlore.dev>
In-Reply-To: <349633.patch.4e632e9c3fe0@nixpkgs.nixlore.dev>
References: <349633@nixpkgs.nixlore.dev> <349633.patch.4e632e9c3fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349633#discussion_r1807069585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd.nix b/nixos/modules/services/networking/ntp/ntpd.nix
> @@ -132,6 +132,7 @@ in
>  
>          preStart =
>            ''
> +            # shellcheck disable=SC2174
>              mkdir -m 0755 -p ${stateDir}

```suggestion
            mkdir -m 0755 ${stateDir} || true
```
what do you think about this?
