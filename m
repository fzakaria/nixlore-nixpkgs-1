From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Fri, 06 Dec 2024 08:17:53 +0000
Message-ID: <341963.rc1872795019@nixpkgs.nixlore.dev>
In-Reply-To: <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev> <341963.patch.548563bd0e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#discussion_r1872795019
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  checkPhase = ''
> +    python manage.py test bookmarks.tests
> +
> +    export PLAYWRIGHT_BROWSERS_PATH=${pkgs.playwright-driver.browsers}
> +    export PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true
> +    python manage.py test bookmarks.e2e --pattern="e2e_test_*.py"
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    python manage.py test bookmarks.tests

    export PLAYWRIGHT_BROWSERS_PATH=${pkgs.playwright-driver.browsers}
    export PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true
    python manage.py test bookmarks.e2e --pattern="e2e_test_*.py"
    runHook postCheck
  '';
```
