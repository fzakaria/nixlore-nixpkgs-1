From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2024.12.1
Date: Mon, 11 Nov 2024 15:44:03 +0000
Message-ID: <341253.rc1836870168@nixpkgs.nixlore.dev>
In-Reply-To: <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
References: <341253@nixpkgs.nixlore.dev> <341253.patch.546d81fb0518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341253#discussion_r1836870168
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  src = "${archive}/${source.name}.AppImage";
> +
> +  contents = appimageTools.extract {
> +    inherit pname version src;
> +    postExtract = ''
> +      substituteInPlace $out/yaak-app.desktop --replace-fail 'yaak-app' '${pname}'

```suggestion
      substituteInPlace $out/yaak-app.desktop --replace-fail 'yaak-app' 'yaak'
```
