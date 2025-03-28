From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Fri, 28 Mar 2025 14:32:36 +0000
Message-ID: <348290.c2761541169@nixpkgs.nixlore.dev>
In-Reply-To: <348290@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#issuecomment-2761541169
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**FYI:** When using `DynamicUser=true`, it seems that secrets managed by `sops-nix` must be loaded via systemd's `LoadCredential` feature.  
See [this comment for context](https://github.com/Mic92/sops-nix/issues/198#issuecomment-2661109507).

However, the upstream `godns` service does not currently support environment variables in file paths, which is needed to reference credentials like `$CREDENTIALS_DIRECTORY/secret_name`.

I’ve submitted a PR to `godns` to add support: https://github.com/TimothyYe/godns/pull/270

[source 1]: https://github.com/Mic92/sops-nix/issues/198#issuecomment-2661109507
