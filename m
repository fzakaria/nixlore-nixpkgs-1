From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-to-ntfy: init at 0-unstable-2024-10-04
Date: Mon, 07 Oct 2024 00:12:34 +0000
Message-ID: <346731.rc1789315270@nixpkgs.nixlore.dev>
In-Reply-To: <346731.patch.e8207a15c0b7@nixpkgs.nixlore.dev>
References: <346731@nixpkgs.nixlore.dev> <346731.patch.e8207a15c0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346731#discussion_r1789315270
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-to-ntfy/package.nix b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    lib.optionals (stdenv.isLinux) [ pkgs.openssl ]
> +    ++ lib.optionals (stdenv.isDarwin) [ pkgs.darwin.apple_sdk.frameworks.Security ];
> +
> +  meta = {
> +    description = "Bridge to bring Grafana Webhook alerts to ntfy.sh";
> +    homepage = "https://github.com/kittyandrew/grafana-to-ntfy";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ jeyemwey ];

```suggestion
    maintainers = with lib.maintainers; [ jeyemwey ];
    mainProgram = "grafana-to-ntfy";
```
