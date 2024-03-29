From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No copy closure with --target-host and --use-remote-sudo
Date: Fri, 29 Mar 2024 14:05:55 +0000
Message-ID: <299996.c2027294203@nixpkgs.nixlore.dev>
In-Reply-To: <299996@nixpkgs.nixlore.dev>
References: <299996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299996#issuecomment-2027294203
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix assumes that SSH store with "localhost" host part is a local store: https://github.com/NixOS/nix/blob/master/src/libstore/ssh.cc#L11, so nothing gets copied over to the remote side.
