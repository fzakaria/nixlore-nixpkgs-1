From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-ide: Init at 2.2.1
Date: Thu, 07 Dec 2023 10:32:19 +0000
Message-ID: <272554.rc1418741141@nixpkgs.nixlore.dev>
In-Reply-To: <272554.patch.0df63f75c23a@nixpkgs.nixlore.dev>
References: <272554@nixpkgs.nixlore.dev> <272554.patch.0df63f75c23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272554#discussion_r1418741141
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  extraPkgs = pkgs: with pkgs; [ libsecret ];
> +
> +  meta = with lib; {
> +    description = "Open-source electronics prototyping platform";
> +    homepage = "https://www.arduino.cc/en/software";
> +    changelog = "https://github.com/arduino/arduino-ide/releases/tag/${version}";
> +    license = licenses.agpl3;

issue: `agpl3` is a legacy alias, to be removed.

```suggestion
    license = licenses.agpl3Only;
```
