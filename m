From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra_3_0, cassandra_3_11: remove due to EOL
Date: Tue, 22 Apr 2025 08:05:26 +0000
Message-ID: <392377.rc2053569605@nixpkgs.nixlore.dev>
In-Reply-To: <392377.patch.ae11d4be17ad@nixpkgs.nixlore.dev>
References: <392377@nixpkgs.nixlore.dev> <392377.patch.ae11d4be17ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392377#discussion_r2053569605
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
> @@ -112,14 +104,12 @@ let
> [...]
> -    ]
> -    ++ optionals cfg.remoteJmx [
> -      "-Djava.rmi.server.hostname=${cfg.rpcAddress}"
> -    ]
> -    ++ optionals atLeast4 [
>        # Historically, we don't use a log dir, whereas the upstream scripts do
>        # expect this. We override those by providing our own -Xlog:gc flag.
>        "-Xlog:gc=warning,heap*=warning,age*=warning,safepoint=warning,promotion*=warning"

this seems wrong. This now is conditional on `cfg.jmxRoles != []` but probably shoudn't be?
