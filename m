From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Sun, 09 Jun 2024 13:45:16 +0000
Message-ID: <299093.rc1632299131@nixpkgs.nixlore.dev>
In-Reply-To: <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1632299131
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/libical/vzic";
> +    description = "A program to convert the IANA timezone database files into VTIMEZONE files compatible with the iCalendar specification";
> +    mainProgram = "vzic";
> +    license = with lib.licenses; [ gpl2Plus ];
> +    maintainers = with lib.maintainers; [ moraxyc ];
> +    platforms = lib.platforms.unix;
> +  };

If we need to execute what we built, then we'll need to have an emulator available. If there is none, then the derivation cannot be built.

```suggestion
    broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
  };
```
