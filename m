From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek-todo: init at 2.0.14
Date: Fri, 01 Nov 2024 18:39:11 +0000
Message-ID: <347525.rc1826172395@nixpkgs.nixlore.dev>
In-Reply-To: <347525.patch.c061ca35a8fc@nixpkgs.nixlore.dev>
References: <347525@nixpkgs.nixlore.dev> <347525.patch.c061ca35a8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347525#discussion_r1826172395
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +          hash = "sha256-f5mMSRa+gAoakOy9TSZeALqCylGLd0nUJIh8o+LWAro=";
> +        };
> +        x86_64-linux = {
> +          url = "https://github.com/ransome1/sleek/releases/download/v${version}/sleek-2.0.14.AppImage";
> +          hash = "sha256-d2fLsCI7peuNBtjgHs1qumgPAF9eJeBYiIIffoSv9Jk=";
> +        };
> +      }
> +      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");

```suggestion
      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");
```
