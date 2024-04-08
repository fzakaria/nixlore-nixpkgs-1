From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl-cli: init at 0.8.5
Date: Mon, 08 Apr 2024 09:47:54 +0000
Message-ID: <302488.rc1555540048@nixpkgs.nixlore.dev>
In-Reply-To: <302488.patch.b3d5ac6dfa27@nixpkgs.nixlore.dev>
References: <302488@nixpkgs.nixlore.dev> <302488.patch.b3d5ac6dfa27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302488#discussion_r1555540048
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl-cli/package.nix b/pkgs/by-name/kc/kcl-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-ZjEMgQukhBGY3LWqsGmLj3lKfLtNNaQugQs0cSLMb80=";
> +  };
> +
> +  vendorHash = "sha256-jmqKMB85HxAlwH7FVjHrLCZQYuAJrguRfzIz1yMypjw=";
> +
> +  ldflags = [
> +    "-X=kcl-lang.io/cli/pkg/version.version=${version}"

```suggestion
    "-X=kcl-lang.io/cli/pkg/version.version=${finalAttrs.version}"
```
Think you missed that here.
