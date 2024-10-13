From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild-structured-log-viewer: init at 2.2.356
Date: Sun, 13 Oct 2024 21:12:17 +0000
Message-ID: <348353.rc1798578802@nixpkgs.nixlore.dev>
In-Reply-To: <348353.patch.99be9899faf0@nixpkgs.nixlore.dev>
References: <348353@nixpkgs.nixlore.dev> <348353.patch.99be9899faf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348353#discussion_r1798578802
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    libkrb5
> +  ];
> +
> +  dontDotnetFixup = true;
> +
> +  postFixup =
> +    ''
> +      wrapDotnetProgram $out/lib/${finalAttrs.pname}/StructuredLogViewer.Avalonia $out/bin/${meta.mainProgram}

I'm renaming the executable name from upstream's `StructuredLogViewer.Avalonia` to `msbuild-structured-log-viewer` here, but is that something we should/can do?
