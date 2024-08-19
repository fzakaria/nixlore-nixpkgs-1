From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailsy: init at 5.0.0
Date: Mon, 19 Aug 2024 18:57:43 +0000
Message-ID: <332859.rc1722222189@nixpkgs.nixlore.dev>
In-Reply-To: <332859.patch.53798727067f@nixpkgs.nixlore.dev>
References: <332859@nixpkgs.nixlore.dev> <332859.patch.53798727067f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332859#discussion_r1722222189
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailsy/package.nix b/pkgs/by-name/ma/mailsy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Quickly generate a disposable email straight from terminal";
> +    mainProgram = "mailsy";
> +    homepage = "https://fig.io/manual/mailsy";
> +    license = licenses.mit;
> +    maintainers = [maintainers._404wolf];
> +  };

Don't use `with lib;` (see https://github.com/NixOS/nixpkgs/issues/208242)

```suggestion
  meta = {
    description = "Quickly generate a disposable email straight from terminal";
    mainProgram = "mailsy";
    homepage = "https://fig.io/manual/mailsy";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers._404wolf ];
  };
```
