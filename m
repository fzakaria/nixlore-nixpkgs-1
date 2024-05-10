From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e1s: init at 1.0.34
Date: Fri, 10 May 2024 14:45:41 +0000
Message-ID: <310602.rc1596851851@nixpkgs.nixlore.dev>
In-Reply-To: <310602.patch.bd191d074868@nixpkgs.nixlore.dev>
References: <310602@nixpkgs.nixlore.dev> <310602.patch.bd191d074868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310602#discussion_r1596851851
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Easily Manage AWS ECS Resources in Terminal 🐱";
> +    homepage = "https://github.com/keidarcy/e1s";
> +    changelog = "https://github.com/derailed/e1s/releases/tag/v${version}";
> +    license = licenses.mit;
> +    mainProgram = "e1s";
> +    maintainers = with maintainers; [ keidarcy mdb ezafeire ];

```suggestion
  meta = {
    changelog = "https://github.com/derailed/e1s/releases/tag/v${version}";
    description = "Easily Manage AWS ECS Resources in Terminal 🐱";
    homepage = "https://github.com/keidarcy/e1s";
    license = lib.licenses.mit;
    mainProgram = "e1s";
    maintainers = with maintainers; [
      keidarcy
      mdb
      ezafeire
    ];
```

- Using with lib; is discouraged, you can learn more about it here https://nix.dev/guides/best-practices.html#with-scopes and here https://github.com/NixOS/nixpkgs/pull/293767
- Sorted alphabetically
