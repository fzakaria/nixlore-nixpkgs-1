From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyme: init at 1.5.0
Date: Tue, 24 Oct 2023 06:43:24 +0000
Message-ID: <263017.rc1369690370@nixpkgs.nixlore.dev>
In-Reply-To: <263017.rc1369499711@nixpkgs.nixlore.dev>
References: <263017@nixpkgs.nixlore.dev> <263017.rc1369499711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263017#discussion_r1369690370
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tuna-f1sh/cyme";
> +    description = "A modern cross-platform lsusb";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ h7x4 ];
> +    platforms = platforms.unix;

The default seems to include stuff like `wasm32-wasi` though, which doesn't really make sense for this application.

https://github.com/NixOS/nixpkgs/blob/a9c0720daf7f166918002e6b2fcc272615c95ae0/pkgs/build-support/rust/build-rust-package/default.nix#L153-L168
