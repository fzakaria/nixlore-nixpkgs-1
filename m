From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: exclude TLS arguments when `enableHTTPS` is false
Date: Mon, 16 Sep 2024 19:30:52 +0000
Message-ID: <342203.rc1761768700@nixpkgs.nixlore.dev>
In-Reply-To: <342203.patch.e868bfa5b13f@nixpkgs.nixlore.dev>
References: <342203@nixpkgs.nixlore.dev> <342203.patch.e868bfa5b13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342203#discussion_r1761768700
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -316,13 +316,19 @@ let
> [...]
> +                  (
> +                    lib.optionalAttrs (enableHTTPS) {
> +                      tls-certificate =
> +                        if useACMEHost != null then "${certConfig.directory}/fullchain.pem" else "${tlsCertificate}";
> +                      tls-private-key = if useACMEHost != null then "${certConfig.directory}/key.pem" else "${tlsKey}";
> +                    }
> +                    // extraArgs
> +                  )

I think this would partially break the effect of `lib.recursiveUpdate`. How about something like this instead?

```suggestion
                lib.recursiveUpdate
                  {
                    restrict-to = map hostPortToString restrictTo;
                    websocket-ping-frequency-sec = websocketPingInterval;
                    tls-certificate = if !enableHTTPS then null
                                 else if useACMEHost != null then "${certConfig.directory}/
                                 else "${tlsCertificate}";
                   tls-private-key = if !enableHTTPS then null
                                else if useACMEHost != null then "${certConfig.directory}/key.pem"
                                else "${tlsKey}";
                  } extraArgs;
```

Alternatively you could also use `//` between the two static attrsets, and `recursiveUpdate` the result with `extraArgs`.
