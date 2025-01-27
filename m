From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Mon, 27 Jan 2025 14:04:16 +0000
Message-ID: <294622.rc1930582281@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1930582281
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  checkFlags = "-C ../../tests";
> +
> +  checkTarget = "run-test";
> +
> +  makeFlags = [
> +    "GCC=${stdenv.cc.targetPrefix}gcc"
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +    "XLC=${stdenv.cc.targetPrefix}xlc"

```suggestion
```
xlc is only mentioned in comments. No need to override like this.
