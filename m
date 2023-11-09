From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tomb: 2.9 -> 2.10
Date: Thu, 09 Nov 2023 23:05:00 +0000
Message-ID: <261750.rc1388680583@nixpkgs.nixlore.dev>
In-Reply-To: <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev> <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750#discussion_r1388680583
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -23,22 +41,39 @@ stdenv.mkDerivation rec {
> [...]
>      description = "File encryption on GNU/Linux";
> -    homepage    = "https://www.dyne.org/software/tomb/";
> -    license     = licenses.gpl3;
> -    maintainers = with maintainers; [ peterhoeg ];
> -    platforms   = platforms.linux;
> +    homepage = "https://www.dyne.org/software/tomb/";
> +    changelog = "https://github.com/dyne/Tomb/blob/v${version}/ChangeLog.md";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```

or `gpl3Plus`, depending on what upstream says. [Please view this explanation](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/unclear-gpl.md)
