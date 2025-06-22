From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-caps-viewer: init at 1.20
Date: Sun, 22 Jun 2025 03:19:26 +0000
Message-ID: <418314.rc2160209726@nixpkgs.nixlore.dev>
In-Reply-To: <418314.patch.3045fea7110e@nixpkgs.nixlore.dev>
References: <418314@nixpkgs.nixlore.dev> <418314.patch.3045fea7110e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418314#discussion_r2160209726
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-caps-viewer/package.nix b/pkgs/by-name/op/opencl-caps-viewer/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  qmakeFlags = [
> +    "OpenCLCapsViewer.pro"
> +    "CONFIG+=x11"
> +  ];
> +
> +  installFlags = [ "INSTALL_ROOT=$(out)" ];

```suggestion
  installFlags = [ "INSTALL_ROOT=${placeholder "out"}" ];
```

Using bash syntax in other strings is risky because sometimes `lib.escapeShellArgs` is processing them
