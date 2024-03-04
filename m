From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: support aarch64-darwin
Date: Mon, 04 Mar 2024 06:34:28 +0000
Message-ID: <293165.rc1510650613@nixpkgs.nixlore.dev>
In-Reply-To: <293165.patch.7aa9c29cb6ca@nixpkgs.nixlore.dev>
References: <293165@nixpkgs.nixlore.dev> <293165.patch.7aa9c29cb6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293165#discussion_r1510650613
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/linux.nix b/pkgs/applications/networking/mailreaders/mailspring/linux.nix
> @@ -0,0 +1,92 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib}
> +    cp -ar ./usr/share $out
> +
> +    substituteInPlace $out/share/mailspring/resources/app.asar.unpacked/mailsync \
> +      --replace dirname ${coreutils}/bin/dirname

```suggestion
      --replace-fail dirname ${coreutils}/bin/dirname
```

i know it was like that before, but one less depreciation warning
