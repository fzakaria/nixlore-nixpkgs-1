From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Mon, 28 Apr 2025 15:47:12 +0000
Message-ID: <401730.rc2063970148@nixpkgs.nixlore.dev>
In-Reply-To: <401730.patch.2b0fb592f10e@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.patch.2b0fb592f10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2063970148
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    description = "ROS package library for Python";
> +    homepage = "http://wiki.ros.org/rospkg";
> +    changelog = "https://github.com/ros-infrastructure/rospkg/blob/${version}/CHANGELOG.rst";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +  };

https://github.com/ros-infrastructure/rospkg/blob/db7614e5209137faa6ec01e2edaf34f775780b1a/src/rospkg/rosversion.py#L93 contains a CLI; I imagine this should be a `mainProgram`, callable via its own package (`toPythonApplication`)
