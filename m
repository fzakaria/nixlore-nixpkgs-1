From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netbox_4_3: init at 4.3.2
Date: Thu, 05 Jun 2025 23:00:33 +0000
Message-ID: <414367.rc2130811116@nixpkgs.nixlore.dev>
In-Reply-To: <414367.patch.142421f15564@nixpkgs.nixlore.dev>
References: <414367@nixpkgs.nixlore.dev> <414367.patch.142421f15564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414367#discussion_r2130811116
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_3/package.nix b/pkgs/by-name/ne/netbox_4_3/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  python3,
> +  plugins ? _ps: [ ],
> +  nixosTests,
> +  nix-update-script,
> +}:
> +let
> +  py = python3.override {
> +    packageOverrides = _final: prev: { django = prev.django_5; };

```suggestion
  py = python3.override {
    self = py;
    packageOverrides = _final: prev: { django = prev.django_5; };
```
