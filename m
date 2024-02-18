From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: init at 0.20
Date: Sun, 18 Feb 2024 20:16:22 +0000
Message-ID: <289757.rc1493837037@nixpkgs.nixlore.dev>
In-Reply-To: <289757.rc1493799485@nixpkgs.nixlore.dev>
References: <289757@nixpkgs.nixlore.dev> <289757.rc1493799485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289757#discussion_r1493837037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recoverdm/package.nix b/pkgs/by-name/re/recoverdm/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postInstall = ''
> +    installManPage docs/recoverdm.1
> +  '';
> +
> +  meta = with lib; {
> +    description = "Recover damaged CD DVD and disks with bad sectors";
> +    mainProgram = "recoverdm";
> +    homepage = "https://github.com/D3vil0p3r/recoverdm";

can use https://salsa.debian.org/pkg-security-team/recoverdm ?
```nix
  version = "20-8";
  src = fetchFromGitLab {
    domain = "salsa.debian.org";
    owner = "pkg-security-team";
    repo = "recoverdm";
    rev = "debian/${finalAttrs.version}";
    hash = "sha256-1iW3Ug85ZLGpvG29N5zJt8oooSQGnLsr+8XIcp4aSSM=";
  };
```
