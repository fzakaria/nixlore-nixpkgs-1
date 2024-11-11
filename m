From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xklb: init at 3.0.024
Date: Mon, 11 Nov 2024 12:13:56 +0000
Message-ID: <338506.rc1836578713@nixpkgs.nixlore.dev>
In-Reply-To: <338506@nixpkgs.nixlore.dev>
References: <338506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338506#discussion_r1836578713
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/library/package.nix b/pkgs/by-name/li/library/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  prePatch = ''
> +    # doesn't exists in source distribution
> +    sed -i "/^license.=\|^readme.=/d" pyproject.toml
> +  '';
> +
> +  build-system = [ python3.pkgs.hatchling ];
> +
> +  dependencies = with python3.pkgs; [

```suggestion
  dependencies = with python3Packages; [
```
I think python3Packages is preferred.
