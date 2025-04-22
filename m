From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4.1.1
Date: Tue, 22 Apr 2025 07:32:30 +0000
Message-ID: <400606.rc2053511139@nixpkgs.nixlore.dev>
In-Reply-To: <400606.patch.41ec0a61e6ee@nixpkgs.nixlore.dev>
References: <400606@nixpkgs.nixlore.dev> <400606.patch.41ec0a61e6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400606#discussion_r2053511139
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  cmakeFlags = [
> +    "-DBUILD_TESTING=OFF"
> +  ];
> +
> +  meta = {
> +    description = "CMake modules to build Gazebo projects";
> +    homepage = "https://github.com/gazebosim/gz-cmake";
> +    changelog = "https://github.com/gazebosim/gz-cmake/releases/tag/gz-cmake${lib.versions.major finalAttrs.version}_${finalAttrs.version}";

Use the intermediate variable here, this is the reason why I initially asked you to avoid repeating this logic and abstract it away in an intermediate var.
