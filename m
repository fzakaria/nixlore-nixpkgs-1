From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sat, 20 Jan 2024 19:15:49 +0000
Message-ID: <277661.rc1460619990@nixpkgs.nixlore.dev>
In-Reply-To: <277661.patch.b960a217bd35@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.patch.b960a217bd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1460619990
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hidapi=${ hidapi }/lib/
> +    test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
> +    sed -i -e "s|libhidapi|$hidapi/libhidapi|" src/hhd/controller/lib/hid.py
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/udev/rules.d/
> +    install -m644 $src/usr/lib/udev/rules.d/83-hhd.rules $out/lib/udev/rules.d/

```suggestion
    install -Dm644 $src/usr/lib/udev/rules.d/83-hhd.rules -t $out/lib/udev/rules.d/
```
