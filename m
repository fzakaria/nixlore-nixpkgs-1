From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] themix-gui: init at 1.15.1
Date: Sat, 02 Dec 2023 08:52:56 +0000
Message-ID: <261960.rc1412765248@nixpkgs.nixlore.dev>
In-Reply-To: <261960.patch.37a543002cce@nixpkgs.nixlore.dev>
References: <261960@nixpkgs.nixlore.dev> <261960.patch.37a543002cce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261960#discussion_r1412765248
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/themix-gui/package.nix b/pkgs/by-name/th/themix-gui/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    py
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace packaging/bin/{oomox,themix}-gui --replace python3 ${lib.getExe py}

```suggestion
    substituteInPlace gui.sh packaging/bin/{oomox,themix}-gui --replace python3 ${lib.getExe py}
```
