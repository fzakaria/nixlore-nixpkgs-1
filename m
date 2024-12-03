From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Tue, 03 Dec 2024 21:40:53 +0000
Message-ID: <357976.rc1868402725@nixpkgs.nixlore.dev>
In-Reply-To: <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1868402725
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "Elleo";
> +    repo = "pied";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-I2p3GIb54r9r/phbKJsz/cFw1ECdwZ2RnCYVxjsHzg0=";
> +  };
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +  patches = ./patches/add_piper_tts-path.patch;

```suggestion
  patches = [ ./patches/add_piper_tts-path.patch ];
```

`patches` is supposed to be a list.

Also, but less important: I wouldn't use put the patch file in a `patches` directory unless there are many patches.
You can keep it as is if you thing it's better.
