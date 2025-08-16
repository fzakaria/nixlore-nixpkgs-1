From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] probe-rs-udev-rules: init at 0-unstable-2024-02-25 & picoprobe-udev-rules: remove/rename
Date: Sat, 16 Aug 2025 00:25:00 +0000
Message-ID: <373008.rc2280064762@nixpkgs.nixlore.dev>
In-Reply-To: <373008.patch.380c7975fd0d@nixpkgs.nixlore.dev>
References: <373008@nixpkgs.nixlore.dev> <373008.patch.380c7975fd0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373008#discussion_r2280064762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/probe-rs-udev-rules/package.nix b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $src $out/lib/udev/rules.d/69-probe-rs.rules
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
with lib;  is outdate
