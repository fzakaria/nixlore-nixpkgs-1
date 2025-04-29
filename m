From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dpdk: 24.07 -> 25.03
Date: Tue, 29 Apr 2025 19:49:48 +0000
Message-ID: <402786.rc2067256193@nixpkgs.nixlore.dev>
In-Reply-To: <402786.patch.fbb2875fe1ac@nixpkgs.nixlore.dev>
References: <402786@nixpkgs.nixlore.dev> <402786.patch.fbb2875fe1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402786#discussion_r2067256193
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -42,23 +43,31 @@ let
> [...]
>    postPatch = ''
>      patchShebangs scripts/
>      substituteInPlace CMakeLists.txt \
>        --replace "plugins tools/vppapigen tools/g2 tools/perftool cmake pkg" \
>        "plugins tools/vppapigen tools/g2 tools/perftool cmake"
> +
> +    substituteInPlace pkg/CMakeLists.txt \
> +      --replace "/etc/os-release" "${os-release-fake}"

```suggestion
      --replace-fail "/etc/os-release" "${os-release-fake}"
```
