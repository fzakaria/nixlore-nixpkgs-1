From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Tue, 28 Jan 2025 13:41:52 +0000
Message-ID: <377105.rc1932187626@nixpkgs.nixlore.dev>
In-Reply-To: <377105.patch.e5c691f343ae@nixpkgs.nixlore.dev>
References: <377105@nixpkgs.nixlore.dev> <377105.patch.e5c691f343ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377105#discussion_r1932187626
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "mikeperry-tor";
> +    repo = "vanguards";
> +    rev = "8132fa0e556fbcbb3538ff9b48a2180c0c5e8fbd";
> +    sha256 = "sha256-XauSTgoH6zXv2DXyX2lQc6gy6Ysm41fKnyuWZ3hj7kI=";
> +  };
> +  patches = [ ./python-3.12.patch ];
> +  postPatch = ''
> +    substituteInPlace src/vanguards/main.py --replace-fail \

```suggestion
    # fix import cycle issue
    substituteInPlace src/vanguards/main.py --replace-fail \
```
