From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Sun, 11 Aug 2024 15:05:55 +0000
Message-ID: <332592.rc1713005070@nixpkgs.nixlore.dev>
In-Reply-To: <332592.patch.59cd5ef4eca2@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev> <332592.patch.59cd5ef4eca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#discussion_r1713005070
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    installManPage git-gamble.1
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Tool that blends TDD + TCR to make sure to develop the right thing 😌, baby step by baby step 👶🦶";
> +    longDescription = "Tool that blends [TDD (Test Driven Development)](https://en.wikipedia.org/wiki/Test-driven_development) + [TCR (`test && commit || revert`)](https://medium.com/@kentbeck_7670/test-commit-revert-870bbd756864) to make sure to **develop** the **right** thing 😌, **baby step by baby step** 👶🦶";

The `longDescription` doesn't add any value apart from markdown formatting, hence I'd remove it, same with the subjective language in `description`.
```suggestion
    description = "Tool that blends TDD and TCR";
```
