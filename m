From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Sun, 09 Jun 2024 14:11:00 +0000
Message-ID: <299093.rc1632309632@nixpkgs.nixlore.dev>
In-Reply-To: <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1632309632
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pkg-config,
> +  glib,
> +  tzdata,
> +  libical,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "vzic";
> +  version = "2024a";

This should denote some unique-ish identifier of upstream's version. As-is, this only says which `tzdata` directory will be used for building. That's insufficient, because it's present in multiple commits since its introduction.

```suggestion
  version = "0-unstable-2024-03-09";
```

I think if you want the information to be present in the name, maybe it should be added as a postfix to the `pname`? I.e. `vzic-tzdata2024a`. version is the wrong place, *maybe* unless you pin `src.rev` to the commit that introduced tzdata2024a: https://github.com/libical/vzic/commit/7ff0ce05c32ad3218cd12f71e6194dd1f7add299
