From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: init at 2.43.2
Date: Sun, 22 Jun 2025 03:12:24 +0000
Message-ID: <411164.rc2160208869@nixpkgs.nixlore.dev>
In-Reply-To: <411164.patch.5fc1ba194381@nixpkgs.nixlore.dev>
References: <411164@nixpkgs.nixlore.dev> <411164.patch.5fc1ba194381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411164#discussion_r2160208869
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "temporalio";
> +    repo = "ui-server";
> +    tag = "v${version}";
> +    hash = "sha256-FsW+5FIe7ouKreLh0gdb/s9ChaOkByWRHXjiWts4Gf0=";
> +  };

```suggestion
buildGoModule (finalAttrs:{
  pname = "temporal-ui-server";
  version = "2.37.3";

  src = fetchFromGitHub {
    owner = "temporalio";
    repo = "ui-server";
    tag = "v${finalAttrs.version}";
    hash = "sha256-FsW+5FIe7ouKreLh0gdb/s9ChaOkByWRHXjiWts4Gf0=";
  };
```
