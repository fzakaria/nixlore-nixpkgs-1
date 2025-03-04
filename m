From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-clean-recursive: init at 1.0.0
Date: Tue, 04 Mar 2025 15:04:55 +0000
Message-ID: <386175.rc1979646725@nixpkgs.nixlore.dev>
In-Reply-To: <386175.patch.578a358e20da@nixpkgs.nixlore.dev>
References: <386175@nixpkgs.nixlore.dev> <386175.patch.578a358e20da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386175#discussion_r1979646725
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-clean-recursive/package.nix b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mainProgram = "cargo-clean-recursive";
> +    homepage = "https://github.com/IgaguriMK/cargo-clean-recursive";
> +    license = with licenses; [
> +      asl20 # or
> +      mit
> +    ];
> +    maintainers = with maintainers; [ qubic ];
> +  };

```suggestion
  meta = {
    description = "Cleans all projects under specified directory.";
    mainProgram = "cargo-clean-recursive";
    homepage = "https://github.com/IgaguriMK/cargo-clean-recursive";
    license = with lib.licenses; [
      asl20 # or
      mit
    ];
    maintainers = with lib.maintainers; [ qubic ];
  };
```

We don't usually use `with lib;` either, as it can conflict with a lot of things like `lib.version`.
