From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feluda: init at 1.3.0
Date: Fri, 14 Feb 2025 22:39:38 +0000
Message-ID: <382154.rc1956792719@nixpkgs.nixlore.dev>
In-Reply-To: <382154.patch.c9a51490b1db@nixpkgs.nixlore.dev>
References: <382154@nixpkgs.nixlore.dev> <382154.patch.c9a51490b1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382154#discussion_r1956792719
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feluda/package.nix b/pkgs/by-name/fe/feluda/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Detect license usage restrictions in your project! ";
> +    homepage = "https://github.com/anistark/feluda";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ transgirl_lucy ];
> +    mainProgram = "feluda";
> +  };

please remove with lib; and add a changelog 
```suggestion
  meta = {
    description = "Detect license usage restrictions in your project! ";
    homepage = "https://github.com/anistark/feluda";
    changelog = "https://github.com/anistark/feluda/releases/tag/${version}/CHANGELOG.md"
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ transgirl_lucy ];
    mainProgram = "feluda";
  };
```
