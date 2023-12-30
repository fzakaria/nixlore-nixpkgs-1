From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidelines / Recommendations for when to configure nginx in a service module?
Date: Sat, 30 Dec 2023 13:52:25 +0000
Message-ID: <277723.c1872532134@nixpkgs.nixlore.dev>
In-Reply-To: <277723@nixpkgs.nixlore.dev>
References: <277723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277723#issuecomment-1872532134
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A sample version of recommendations:
 - For services using nginx add the `configureNginx = true/false` parameter, which will allow the user to enable/disable automatic configuration.
 - Add `configureNginxExtra = true/false` parameter, which adds additional headers such as `Strict-Transport-Security` and `Alt-Svc` that are activated depending on whether the `forceSSL` parameter and QUIC protocol are enabled.
 - Add a parameter to override the values set by the `configureNginxExtra` parameter.
 - Disable automatic overriding of `enableACME` and `forceSSL` parameters, so that the user decides whether to enable them or not. For example, if user wants to install a service that works only within local network. The current exception is the `mastodon` service, as it does not work without SSL.
 - Add the ability to automatically compress static files to gzip and brotli format. The feature has already been implemented in `mastodon` and `peertube` services.
