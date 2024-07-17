From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: use minimal jre
Date: Wed, 17 Jul 2024 11:54:15 +0000
Message-ID: <327497.rc1680920537@nixpkgs.nixlore.dev>
In-Reply-To: <327497.rc1678844143@nixpkgs.nixlore.dev>
References: <327497@nixpkgs.nixlore.dev> <327497.rc1678844143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327497#discussion_r1680920537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
> @@ -2,11 +2,22 @@
> [...]
> +let
> +  jre = jre_minimal.override {
> +    modules = [
> +      "java.base"
> +      "java.logging"
> +      "java.xml"
> +    ];
> +    jdk = jre_headless;

> It is only a buildInput at the moment so it should not matter.

It is used in the wrapper line 81 which I also changed.

And yeah, it matters.
With the default we get:
```
 ➜ nix path-info -Sh ./result
/nix/store/29x2krdp8mp4naibigv3xg2vniainmsl-lemminx-0.27.0       453.2 MiB
```
with headless only:
```
 ➜ nix path-info -Sh ./result
/nix/store/jk5l41918vdhjklqc6nwmlg5xdf68rph-lemminx-0.27.0       113.6 MiB
```


Also see https://github.com/NixOS/nixpkgs/blob/7edc243443b44444eba596557de03ee52beca2eb/pkgs/top-level/all-packages.nix#L15911-L15919
