From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 13 Feb 2024 09:39:20 +0000
Message-ID: <267461.rc1487487893@nixpkgs.nixlore.dev>
In-Reply-To: <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1487487893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marcel/package.nix b/pkgs/by-name/ma/marcel/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # The tests use sudo and try to read/write $HOME/.local/share/marcel and /tmp
> +  doCheck = false;
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/marcel \
> +      --replace python3 ${python3Packages.python}/bin/python3
> +    wrapProgram $out/bin/marcel \
> +      --prefix PATH : "$program_PATH:${bash}/bin" \

```suggestion
      --prefix PATH : "$program_PATH:${lib.getBin bash}/bin" \
```
