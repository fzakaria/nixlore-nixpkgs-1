From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbconvert: init at 1.0.4
Date: Sun, 03 Nov 2024 20:49:09 +0000
Message-ID: <350741.rc1827063837@nixpkgs.nixlore.dev>
In-Reply-To: <350741.patch.e7e66352e9c5@nixpkgs.nixlore.dev>
References: <350741@nixpkgs.nixlore.dev> <350741.patch.e7e66352e9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350741#discussion_r1827063837
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbconvert/gui.nix b/pkgs/by-name/cb/cbconvert/gui.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postFixup = ''
> +    substituteInPlace $out/share/metainfo/cbconvert.metainfo.xml \
> +      --replace-fail "io.github.gen2brain.cbconvert" "cbconvert"
> +  '';
> +
> +  meta = cbconvert.meta // {
> +    mainProgram = "${pname}";

```suggestion
    mainProgram = "cbconvert-gui";
```
See #277994
