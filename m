From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-workspace: 1.8.0 -> 1.9.0
Date: Sat, 22 Feb 2025 06:54:58 +0000
Message-ID: <384126.rc1966459022@nixpkgs.nixlore.dev>
In-Reply-To: <384126.patch.50bd78f8b75b@nixpkgs.nixlore.dev>
References: <384126@nixpkgs.nixlore.dev> <384126.patch.50bd78f8b75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384126#discussion_r1966459022
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-workspace/package.nix b/pkgs/by-name/gi/git-workspace/package.nix
> @@ -9,29 +9,31 @@
> [...]
> -  cargoHash = "sha256-iYT45iqKmx+t+xImbQuSv/nAvaiLNrLLqbe8zKAF4Jw=";
> +  cargoHash = "sha256-CaHZivayZNuCi8vID8Qr5j/Ed+GGdNu+7NznvsCb3j0=";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs = [ openssl ];
>  
> +  doCheck = false; # need fhs

```suggestion
  checkFlags = [
    # integration tests, need docker
    # https://rust.testcontainers.org/system_requirements/docker/
    "--skip=test_archive_command"
    "--skip=test_fetch_and_run_commands"
    "--skip=test_update_command"
  ];
```
