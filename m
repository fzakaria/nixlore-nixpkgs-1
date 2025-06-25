From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormchecker: init at 1.10.0
Date: Wed, 25 Jun 2025 06:34:27 +0000
Message-ID: <419571.rc2165904652@nixpkgs.nixlore.dev>
In-Reply-To: <419571.r2956806192@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev> <419571.r2956806192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571#discussion_r2165904652
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stormchecker/carl.nix b/pkgs/by-name/st/stormchecker/carl.nix
> @@ -0,0 +1,60 @@
> [...]
> +    homepage = "https://ths-rwth.github.io/carl/index.html";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.astrobeastie ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    longDescription = ''
> +      CArL-Storm - the Computer ARithmetic and Logic library for the probabilistic model checker Storm. CArL-Storm is based on the Carl library.
> +    '';
> +  };

```suggestion
  meta = {
    description = "CArL-Storm - the Computer ARithmetic and Logic library for the probabilistic model checker Storm.";
    homepage = "https://ths-rwth.github.io/carl/index.html";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      astrobeastie
    ];
    platforms = lib.platforms.unix;
    longDescription = ''
      CArL-Storm - the Computer ARithmetic and Logic library for the probabilistic model checker Storm. CArL-Storm is based on the Carl library.
    '';
  };
```
