From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitrise: init at 2.19.0
Date: Sat, 10 Aug 2024 09:43:35 +0000
Message-ID: <332816.rc1712614090@nixpkgs.nixlore.dev>
In-Reply-To: <332816.patch.5a558cc13f11@nixpkgs.nixlore.dev>
References: <332816@nixpkgs.nixlore.dev> <332816.patch.5a558cc13f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332816#discussion_r1712614090
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/bitrise-io/bitrise/releases/tag/${src.rev}";
> +    description = "Bitrise runner CLI - run your automations on your Mac or Linux machine";
> +    homepage = "https://bitrise.io";
> +    license = lib.licenses.mit;
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ fromSource ];

```suggestion
```
I think this can be omitted:
>  A package with no meta.sourceProvenance set implies it has no known sourceTypes other than fromSource.
(https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance)
