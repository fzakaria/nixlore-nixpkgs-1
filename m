From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vidcutter: init at 6.0.5.3
Date: Tue, 05 Nov 2024 15:23:49 +0000
Message-ID: <353504.rc1829550961@nixpkgs.nixlore.dev>
In-Reply-To: <353504.patch.d19b53a5719f@nixpkgs.nixlore.dev>
References: <353504@nixpkgs.nixlore.dev> <353504.patch.d19b53a5719f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353504#discussion_r1829550961
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vidcutter/package.nix b/pkgs/by-name/vi/vidcutter/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  dependencies = with python3Packages; [
> +    pyopengl
> +    pyqt5
> +    simplejson
> +  ];
> +
> +  dontWrapQtApps = true;
> +  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];

```suggestion
  makeWrapperArgs = [
    "\${qtWrapperArgs[@]}"
    "--prefix PATH : ${lib.makeBinPath [ ffmpeg mediainfo ]}"
  ];
```
