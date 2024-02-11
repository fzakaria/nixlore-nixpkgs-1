From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 11 Feb 2024 22:45:32 +0000
Message-ID: <264087.rc1485680374@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.6d6935549997@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.6d6935549997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1485680374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -26,6 +28,28 @@
> [...]
> +let
> +  paaCerts = stdenvNoCC.mkDerivation {
> +    name = "matter-server-paa-certificates";
> +
> +    src = fetchFromGitHub {
> +      owner = "project-chip";
> +      repo = "connectedhomeip";
> +      rev = "refs/tags/v1.2.0.1";

```suggestion
      rev = "refs/tags/v${version}";
```
