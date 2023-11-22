From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd-ui: 0.2 -> 0.4
Date: Wed, 22 Nov 2023 19:46:44 +0000
Message-ID: <269199.rc1402650667@nixpkgs.nixlore.dev>
In-Reply-To: <269199.patch.78f17a3aaa29@nixpkgs.nixlore.dev>
References: <269199@nixpkgs.nixlore.dev> <269199.patch.78f17a3aaa29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269199#discussion_r1402650667
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxd/ui.nix b/nixos/tests/lxd/ui.nix
> @@ -11,9 +11,37 @@ import ../make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
> +
> +          driver = webdriver.Firefox(options=options, service=service)
> +          driver.implicitly_wait(10)
> +          driver.get("https://localhost:8443/ui")
> +
> +          wait = WebDriverWait(driver, 60)
> +
> +          assert len(driver.find_elements(By.CLASS_NAME, "l-application")) > 0

These elements only appear on the page if the JavaScript bundle inits itself properly and renders the app.
