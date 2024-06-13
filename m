From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vndr: migrate to buildGoModule
Date: Thu, 13 Jun 2024 17:31:40 +0000
Message-ID: <318798.rc1638643221@nixpkgs.nixlore.dev>
In-Reply-To: <318798.patch.6312c83e4a29@nixpkgs.nixlore.dev>
References: <318798@nixpkgs.nixlore.dev> <318798.patch.6312c83e4a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318798#discussion_r1638643221
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vn/vndr/package.nix b/pkgs/by-name/vn/vndr/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "LK4D4";
> +    repo = "vndr";
> +    rev = "87603e47e8ea2ddac96f508fc9e9d6fc17b198b0";
> +    sha256 = "sha256-L7OemAPCv7epOVmjrDDtiGqQqzscm5zj3C6dsZP4uUc=";
> +  };
> +

```suggestion

  postPatch = ''
    go mod init github.com/LK4D4/vndr
  '';
```
Patch isn't really needed, we can just init the module postPatch.
