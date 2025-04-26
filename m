From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch: reduce hard dependencies
Date: Sat, 26 Apr 2025 04:06:01 +0000
Message-ID: <401717.c2831818919@nixpkgs.nixlore.dev>
In-Reply-To: <401717@nixpkgs.nixlore.dev>
References: <401717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401717#issuecomment-2831818919
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI python is a hard dep due to https://github.com/fastfetch-cli/fastfetch/blob/dev/completions/fastfetch.fish#L106. Still that's likely a non-issue, most systems will have python in the closure already.

However, I think the `postInstall` could be removed, saving a significant bit. It inexplicably sets `LD_LIBRARY_PATH` ever since the init PR (#241997) but this should never be necessary if correctly linked.
