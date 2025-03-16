From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Sun, 16 Mar 2025 06:10:17 +0000
Message-ID: <363609.rc1997494657@nixpkgs.nixlore.dev>
In-Reply-To: <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev> <363609.patch.780f2002ebe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#discussion_r1997494657
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -1,14 +1,29 @@
> [...]
> +      src = builtins.fetchGit {
> +        url = "https://gitlab.freedesktop.org/depau/libfprint.git";
> +        ref = "elanmoc2";
> +        rev = "f4439ce96b2938fea8d4f42223d7faea05bd4048";
> +      };
> +    });
> +    fprintd = prev.fprintd.overrideAttrs (old: {
> +      mesonCheckFlags = [

I have these same checks disabled in my elanmoc2 setup, however for a wider release, disabling checks because they fail is not acceptable.

At a minimum, the checks should have a note why they are disabled, and ideally should include why they will NOT pass in the current state.
