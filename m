From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework-browser: init at 19.6.2
Date: Sat, 26 Jul 2025 16:50:12 +0000
Message-ID: <425503.rc2233099164@nixpkgs.nixlore.dev>
In-Reply-To: <425503.rc2232948660@nixpkgs.nixlore.dev>
References: <425503@nixpkgs.nixlore.dev> <425503.rc2232948660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425503#discussion_r2233099164
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-browser/default.nix b/pkgs/development/python-modules/robotframework-browser/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    if not "PLAYWRIGHT_BROWSERS_PATH" in os.environ:
> +        os.environ["PLAYWRIGHT_BROWSERS_PATH"] = "${playwright-driver.browsers}"
> +    if not "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS" in os.environ:
> +        os.environ["PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS"] = "true"
> +    EOF
> +  '';
> +
> +  meta = with lib; {

What do you mean? If I remove the `with lib` I get:
```
       error: undefined variable 'maintainers'
       at /home/leo/nixpkgs/pkgs/development/python-modules/robotframework-browser/default.nix:122:24:
          121|     license = licenses.asl20;
          122|     maintainers = with maintainers; [ tobiasBora ];
             |                        ^
          123|   };
```
