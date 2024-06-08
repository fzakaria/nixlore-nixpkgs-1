From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sat, 08 Jun 2024 22:53:41 +0000
Message-ID: <316731.rc1632127024@nixpkgs.nixlore.dev>
In-Reply-To: <316731.patch.38649d653654@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.patch.38649d653654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1632127024
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/tests.nix b/pkgs/by-name/nu/nuv/tests.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +runCommand "nuv-test-run"
> +{
> +  nativeBuildInputs = [ nuv ];
> +} ''
> +  export HOME=/tmp
> +  export NUV_REPO=""
> +  export NUV_ROOT=/tmp/.nuv/3.0.0/olaris

can you use mktemp https://www.gnu.org/software/autogen/mktemp.html?

```suggestion
  export NUV_ROOT=$(mktemp -d /tmp/.nuv-XXXXX)
```
