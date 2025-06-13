From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lttng-ust: 2.13.8 -> 2.13.9, modernize
Date: Fri, 13 Jun 2025 12:41:54 +0000
Message-ID: <413294.rc2145013290@nixpkgs.nixlore.dev>
In-Reply-To: <413294.patch.a24c1126ea54@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev> <413294.patch.a24c1126ea54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294#discussion_r2145013290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/lttng-ust/package.nix b/pkgs/by-name/lt/lttng-ust/package.nix
> @@ -35,35 +42,64 @@ stdenv.mkDerivation rec {
> [...]
> +  };
> +
> +  meta = {
>      description = "LTTng Userspace Tracer libraries";
>      mainProgram = "lttng-gen-tp";
>      homepage = "https://lttng.org/";
> -    license = with licenses; [
> +    changelog = "https://github.com/lttng/lttng-ust/blob/master/ChangeLog";

```suggestion
    changelog = "https://github.com/lttng/lttng-ust/blob/v${finalAttrs.version}/ChangeLog";
```
