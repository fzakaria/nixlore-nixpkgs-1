From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Tue, 20 Feb 2024 09:22:45 +0000
Message-ID: <289934.rc1495491114@nixpkgs.nixlore.dev>
In-Reply-To: <289934.rc1495473328@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.rc1495473328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1495491114
X-GitHub-Login: jnsgruk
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

The problem is finding something meaningful to latch onto in the UI. Happy to change this to match that string though.
