From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: ensure that NIX_SSL_CERT_FILE is readable before using it
Date: Sun, 13 Apr 2025 06:43:47 +0000
Message-ID: <345322.c2799801633@nixpkgs.nixlore.dev>
In-Reply-To: <345322@nixpkgs.nixlore.dev>
References: <345322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345322#issuecomment-2799801633
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it would also be nicer to convert this to a postHook now, and not set stuff right away. The only reason the hook worked before is that stdenv's SSL_CERT_FILE setup comes after sourcing all setup hooks:

https://github.com/NixOS/nixpkgs/blob/10189aca67b6595de22c3b48f4fba3517694a353/pkgs/stdenv/generic/setup.sh#L1007-L1015

With this fix, it would overwrite that value.

(unlike the merge conflict, this suggestion doesn't block merging)
