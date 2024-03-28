From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Thu, 28 Mar 2024 07:11:39 +0000
Message-ID: <296361.rc1542418704@nixpkgs.nixlore.dev>
In-Reply-To: <296361.patch.466b994af99a@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.patch.466b994af99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1542418704
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/workout-tracker.nix b/nixos/tests/workout-tracker.nix
> @@ -0,0 +1,29 @@
> [...]
> +      machine.wait_for_unit("workout-tracker.service")
> +      # wait for workout-tracker to fully come up
> +      machine.sleep(30)
> +
> +      with subtest("workout-tracker service starts"):
> +          machine.succeed(
> +              "curl -sSfL http://localhost:8080/ > /dev/null"
> +          )

It would be better if this was:
```suggestion
      with subtest("workout-tracker service starts"):
          machine.wait_until_succeeds(
              "curl -sSfL http://localhost:8080/ > /dev/null",
              timeout=30
          )
```
