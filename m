From: "0xTheFr34k" <0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 20:34:57 +0000
Message-ID: <389069.rc1990091662@nixpkgs.nixlore.dev>
In-Reply-To: <389069.rc1990087252@nixpkgs.nixlore.dev>
References: <389069@nixpkgs.nixlore.dev> <389069.rc1990087252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389069#discussion_r1990091662
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -6,12 +6,21 @@
> [...]
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'rich~=13.7.1' 'rich>=13.7.1'
> +  '';
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    pdm-backend

its required by  exegol
