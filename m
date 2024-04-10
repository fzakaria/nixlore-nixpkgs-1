From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Wed, 10 Apr 2024 17:01:28 +0000
Message-ID: <302300.rc1559804270@nixpkgs.nixlore.dev>
In-Reply-To: <302300.patch.b6ef9ffdfd54@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev> <302300.patch.b6ef9ffdfd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#discussion_r1559804270
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/compress-firmware.nix b/pkgs/build-support/kernel/compress-firmware.nix
> @@ -1,24 +1,38 @@
> [...]
> +      ext = "xz";
> +      nativeBuildInputs = [ ];
> +      cmd = file: target: ''xz -9c -T1 -C crc32 --lzma2=dict=2MiB "${file}" > "${target}"'';
> +    };
> +    zstd = {
> +      ext = "zst";
> +      nativeBuildInputs = [ zstd ];
> +      cmd = file: target: ''zstd -T1 -6 --check -f "${file}" -o "${target}"'';

```suggestion
      cmd = file: target: ''zstd -T1 -19 --long --check -f "${file}" -o "${target}"'';
```
You can go as high as level 19, and `--long` should work too. This is consistent with what is configured for `xz`.
