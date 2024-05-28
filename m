From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortivpn-webview: init at 1.2.0
Date: Tue, 28 May 2024 14:09:19 +0000
Message-ID: <302409.rc1617315290@nixpkgs.nixlore.dev>
In-Reply-To: <302409.patch.a45a079bbc27@nixpkgs.nixlore.dev>
References: <302409@nixpkgs.nixlore.dev> <302409.patch.a45a079bbc27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302409#discussion_r1617315290
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn-webview/package.nix b/pkgs/by-name/op/openfortivpn-webview/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  npmDepsHash = "sha256-Vf8R0+RXHlXwPOnPENw8ooxIXT3kSppQmB2yk5TWEwg=";
> +  dontNpmBuild = true;
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +
> +  meta = with lib; {

`with lib` is controversial - it's caused issues in the past. I'd instead do:
```nix
with lib.maintainers; [ ... ];
```
etc.
