From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eintopf: init; eintopf: init at 0.13.16
Date: Thu, 04 Jul 2024 12:59:00 +0000
Message-ID: <293210.rc1665679184@nixpkgs.nixlore.dev>
In-Reply-To: <293210.patch.5f4c03050423@nixpkgs.nixlore.dev>
References: <293210@nixpkgs.nixlore.dev> <293210.patch.5f4c03050423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293210#discussion_r1665679184
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eintopf/package.nix b/pkgs/by-name/ei/eintopf/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  passthru.tests = {
> +    inherit (nixosTests) eintopf;
> +  };
> +
> +  meta = with lib; {
> +    description = "A calendar for Stuttgart, showing events, groups and places";
> +    homepage = "https://codeberg.org/Klasse-Methode/eintopf";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

The only GPL License in [`eintopf/LICENSES`](https://codeberg.org/Klasse-Methode/eintopf/src/branch/main/LICENSES) is the GPL-3.0-or-later.

(And just for the record, the license is a bit weird since the [README.md](https://codeberg.org/Klasse-Methode/eintopf/src/branch/main/README.md) mentions it being licensed under the AGPL (which it was until the license change(?) two months ago)
