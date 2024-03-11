From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Mon, 11 Mar 2024 01:50:19 +0000
Message-ID: <291176.rc1519057214@nixpkgs.nixlore.dev>
In-Reply-To: <291176@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1519057214
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1926,6 +1926,8 @@ with pkgs;
>  
>    kubevirt = callPackage ../tools/virtualization/kubevirt { };
>  
> +  lastversion = with python3Packages; toPythonApplication lastversion;

Call me insane, but it would be interesting to put the code below in `pkgs/by-name/la/lastversion/package.nix`:

```nix
{ python3Packages }:

python3Packages.toPythonApplication python3Packages.lastversion
# or the shorter
# with python3Packages; toPythonApplication lastversion
```

and remove that line from `all-packages.nix`.
