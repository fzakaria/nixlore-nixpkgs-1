From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Fri, 11 Oct 2024 19:07:41 +0000
Message-ID: <346281.rc1797332818@nixpkgs.nixlore.dev>
In-Reply-To: <346281.patch.54c14e4e858f@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.patch.54c14e4e858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797332818
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-AbdtH3ha/Bzj9tAkp4OhjRcUZilUEt+At0LukWN2LJU=";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs scripts/
> +    substituteInPlace CMakeLists.txt \
> +      --replace "plugins tools/vppapigen tools/g2 tools/perftool cmake pkg" "plugins tools/vppapigen tools/g2 tools/perftool cmake"

```suggestion
      --replace "plugins tools/vppapigen tools/g2 tools/perftool cmake pkg" \
      "plugins tools/vppapigen tools/g2 tools/perftool cmake"
```
