From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Sun, 14 Jun 2026 21:16:57 +0000
Message-ID: <368234.rc3410265689@nixpkgs.nixlore.dev>
In-Reply-To: <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev> <368234.patch.21fb5a168039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#discussion_r3410265689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -199,6 +199,15 @@ in
> [...]
>            };
> +          customUnitConfig = {
> +            inherit passwordFile paths;
> +            repository = remoteRepository;
> +            unitConfig = {
> +              documentation = [ "custom-unit-config-was-written" ];
> +              # confirm that nested attrs also merge
> +              serviceConfig = { };

```suggestion
              serviceConfig = {
                ExecPreStart = "${lib.getExe' echo coreutils} works";
              };
```
