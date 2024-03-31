From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pvsneslib: init at 4.2.0
Date: Sun, 31 Mar 2024 21:13:29 +0000
Message-ID: <300270.rc1545803226@nixpkgs.nixlore.dev>
In-Reply-To: <300270.patch.db521d5f4819@nixpkgs.nixlore.dev>
References: <300270@nixpkgs.nixlore.dev> <300270.patch.db521d5f4819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300270#discussion_r1545803226
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = with lib; {
> +    description = "Free and open source development kit for the Nintendo SNES";
> +    homepage = "https://github.com/alekmaul/pvsneslib";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ soyouzpanda ];
> +    mainProgram = "pvsneslib";
> +    platforms = platforms.all;
> +  };

Suggestion: get rid of nested with

```suggestion
  meta = {
    description = "Free and open source development kit for the Nintendo SNES";
    homepage = "https://github.com/alekmaul/pvsneslib";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ soyouzpanda ];
    mainProgram = "pvsneslib";
    platforms = lib.platforms.all;
  };
```
