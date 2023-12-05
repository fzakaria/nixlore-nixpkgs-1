From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nh: init at 3.4.12
Date: Tue, 05 Dec 2023 15:45:56 +0000
Message-ID: <272255.rc1415841562@nixpkgs.nixlore.dev>
In-Reply-To: <272255.patch.b62d471f62a2@nixpkgs.nixlore.dev>
References: <272255@nixpkgs.nixlore.dev> <272255.patch.b62d471f62a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272255#discussion_r1415841562
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "nh";
> +
> +  src = fetchFromGitHub {
> +    owner = "ViperML";
> +    repo = "nh";
> +    rev = version;
> +    hash = "sha256-V5TQ/1loQnegDjfLh61DxBWEQZivYEBq2kQpT0fn2cQ=";
> +  };

Seems as if you messed up the `rev`.

I think best would be `refs/tags/v${version}`.

```text
source> building '/nix/store/jyqhkp4fdv8qa43ghkb3059c6v8cswb8-source.drv'
source>
source> trying https://github.com/ViperML/nh/archive/3.4.12.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0    14    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
```
