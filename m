From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sat, 26 Apr 2025 20:37:49 +0000
Message-ID: <383191.rc2061603845@nixpkgs.nixlore.dev>
In-Reply-To: <383191.patch.b33937b00f85@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev> <383191.patch.b33937b00f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#discussion_r2061603845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pythonRelaxDeps = [ "faster-whisper" ];
> +
> +  pythonImportsCheck = [ "whisperx" ];
> +
> +  # No tests in repository
> +  doCheck = false;
> +
> +  makeWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pkgs.ffmpeg ]}" ];

```suggestion
  makeWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ffmpeg ]}" ];
```
