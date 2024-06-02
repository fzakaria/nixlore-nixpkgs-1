From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lime3ds: init at 2114
Date: Sun, 02 Jun 2024 15:46:57 +0000
Message-ID: <313821.rc1623497021@nixpkgs.nixlore.dev>
In-Reply-To: <313821.patch.60c881713318@nixpkgs.nixlore.dev>
References: <313821@nixpkgs.nixlore.dev> <313821.patch.60c881713318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313821#discussion_r1623497021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    ln -s ${compat-list} ./dist/compatibility_list/compatibility_list.json
> +
> +    # We already know the submodules are present
> +    substituteInPlace CMakeLists.txt \
> +      --replace "check_submodules_present()" ""
> +
> +    # Add gamemode
> +    substituteInPlace externals/gamemode/include/gamemode_client.h --replace "libgamemode.so.0" "${lib.getLib gamemode}/lib/libgamemode.so.0"

```suggestion
      --replace-fail "check_submodules_present()" ""

    # Add gamemode
    substituteInPlace externals/gamemode/include/gamemode_client.h \
      --replace-fail "libgamemode.so.0" "${lib.getLib gamemode}/lib/libgamemode.so.0"
```
