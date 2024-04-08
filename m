From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Mon, 08 Apr 2024 19:57:53 +0000
Message-ID: <301553.rc1556372089@nixpkgs.nixlore.dev>
In-Reply-To: <301553.patch.f5b40ab6b5b3@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev> <301553.patch.f5b40ab6b5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#discussion_r1556372089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -57,21 +58,31 @@ let
> [...]
>    patches = [
> +    (substituteAll {
> +      src = ./hardcode-paths.patch;
> +      inherit crun;
> +      inherit runc;
> +      inherit gvisor;
> +      inherit youki;
> +      inherit conmon;

```suggestion
      inherit crun runc gvisor youki conmon;
```
