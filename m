From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa: init at unstable-2023-11-29
Date: Sat, 02 Dec 2023 09:19:12 +0000
Message-ID: <271073.rc1412770147@nixpkgs.nixlore.dev>
In-Reply-To: <271073.patch.40ffdaf0b69b@nixpkgs.nixlore.dev>
References: <271073@nixpkgs.nixlore.dev> <271073.patch.40ffdaf0b69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271073#discussion_r1412770147
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa/package.nix b/pkgs/by-name/ha/hayabusa/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +    vulkan-loader
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's|/usr/local|${placeholder "out"}|g' src/daemon/hayabusa.service

```suggestion
    substituteInPlace src/daemon/hayabusa.service \
      --replace "/usr/local" "${placeholder "out"}"
```
