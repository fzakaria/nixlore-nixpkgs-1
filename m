From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sun, 27 Apr 2025 18:23:40 +0000
Message-ID: <383191.rc2062693088@nixpkgs.nixlore.dev>
In-Reply-To: <383191.patch.b33937b00f85@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev> <383191.patch.b33937b00f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#discussion_r2062693088
X-GitHub-Login: niklaskorz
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
  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ pkgs.ffmpeg ]}" ];
```
