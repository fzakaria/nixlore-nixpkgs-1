From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: support aarch64-darwin
Date: Mon, 04 Mar 2024 06:34:41 +0000
Message-ID: <293165.rc1510650765@nixpkgs.nixlore.dev>
In-Reply-To: <293165.patch.7aa9c29cb6ca@nixpkgs.nixlore.dev>
References: <293165@nixpkgs.nixlore.dev> <293165.patch.7aa9c29cb6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293165#discussion_r1510650765
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/linux.nix b/pkgs/applications/networking/mailreaders/mailspring/linux.nix
> @@ -0,0 +1,92 @@
> [...]
> +    ln -s ${lib.getLib openssl}/lib/libcrypto.so $out/lib/libcrypto.so.1.0.0
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = /* sh */ ''
> +    substituteInPlace $out/share/applications/Mailspring.desktop \
> +      --replace Exec=mailspring Exec=$out/bin/mailspring

```suggestion
      --replace-fail Exec=mailspring Exec=$out/bin/mailspring
```
