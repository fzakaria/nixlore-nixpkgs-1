From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ooklaserver: init module
Date: Wed, 02 Oct 2024 19:38:49 +0000
Message-ID: <345917.rc1785132779@nixpkgs.nixlore.dev>
In-Reply-To: <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
References: <345917@nixpkgs.nixlore.dev> <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345917#discussion_r1785132779
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ooklaserver.nix b/nixos/modules/services/misc/ooklaserver.nix
> @@ -0,0 +1,201 @@
> [...]
> +          clientAuthToken.denyInvalid = mkDefault true;
> +          websocket.frameSizeLimitBytes = mkDefault 5242880;
> +          http.maxHeadersSize = mkDefault 65536;
> +        };
> +        openSSL.server = {
> +          certificateFile = "/run/credentials/${config.systemd.services.ooklaserver.name}/cert.pem";
> +          privateKeyFile = "/run/credentials/${config.systemd.services.ooklaserver.name}/key.pem";
> +          minimumTLSProtocol = mkDefault "1.2";

I believe all major web browsers have supported TLS 1.3 for quite a while (since around 2019?), but I don’t know if there might be other kinds of client.

TLS 1.2 usually requires restriction of supported cipher suites for security, whereas TLS 1.3 is secure by default. Considering that no sensitive data is transferred during a speed test, this might however be irrelevant.
