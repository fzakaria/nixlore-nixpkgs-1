From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Tue, 20 Feb 2024 09:10:48 +0000
Message-ID: <289934.rc1495473328@nixpkgs.nixlore.dev>
In-Reply-To: <289934.patch.41a1acde71b8@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.patch.41a1acde71b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1495473328
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/scrutiny.nix b/nixos/tests/scrutiny.nix
> @@ -0,0 +1,66 @@
> [...]
> +            driver = webdriver.Firefox(options=options, service=service)
> +            driver.implicitly_wait(10)
> +            driver.get("http://localhost:8080/web/dashboard")
> +
> +            wait = WebDriverWait(driver, 60)
> +
> +            assert len(driver.find_elements(By.CLASS_NAME, "mat-button-wrapper")) > 0
> +            assert len(driver.find_elements(By.CLASS_NAME, "top-bar")) > 0

Why are we looking for the class names here? Couldn't we match a string like "Drive health at a glance" or so?
