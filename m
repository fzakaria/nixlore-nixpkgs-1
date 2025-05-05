From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown: init at 0.1.1
Date: Mon, 05 May 2025 00:17:04 +0000
Message-ID: <404236.rc2072753014@nixpkgs.nixlore.dev>
In-Reply-To: <404236.patch.01fcdd664c89@nixpkgs.nixlore.dev>
References: <404236@nixpkgs.nixlore.dev> <404236.patch.01fcdd664c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404236#discussion_r2072753014
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/markitdown/magika.nix b/pkgs/tools/text/markitdown/magika.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeCheckInputs = with python.pkgs; [
> +    pytest-xdist
> +    pytest
> +  ];
> +
> +  pythonImportsCheck = [ "magika" ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times.
