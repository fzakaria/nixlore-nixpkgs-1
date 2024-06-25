From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antimatter-dimensions: init at 0-unstable-2024-05-11
Date: Tue, 25 Jun 2024 13:06:21 +0000
Message-ID: <317242.rc1652790202@nixpkgs.nixlore.dev>
In-Reply-To: <317242.rc1651910111@nixpkgs.nixlore.dev>
References: <317242@nixpkgs.nixlore.dev> <317242.rc1651910111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317242#discussion_r1652790202
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  nativeBuildInputs = [
> +    # build script calls git to get git hash, message and author
> +    # since fetchFromGitHub doesn't provide this information
> +    # create a dummy git
> +    (writeScriptBin "git" ''
> +      echo "unknown"
> +    '')
> +  ];

using `leaveDotGit` will make the output non-deterministic, since obviously .git can change easily. You'll get random hash mismatchs. If you really need the commit hash, message, id, you can [design an updateScript](https://github.com/NixOS/nixpkgs/commit/7b136032a56ca0bf1eac8d32bbf298a8dafdf976), that'll generate a structured output (json) and use it.
