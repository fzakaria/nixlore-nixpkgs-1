From: "THS-on" <THS-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: revert enabling TLS verification when `NIX_SSL_CERT_FILE`
Date: Mon, 27 Jul 2026 12:02:17 +0000
Message-ID: <351420.c5091027445@nixpkgs.nixlore.dev>
In-Reply-To: <351420@nixpkgs.nixlore.dev>
References: <351420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351420#issuecomment-5091027445
X-GitHub-Login: THS-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works as a workaround in case that someone else also needs to use fetchurl with a custom certificate bundle:
```
systemd.services.nix-daemon.environment = {
  NIX_CURL_FLAGS = "--cacert ${certBundle}";
};
```
