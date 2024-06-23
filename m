From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb
Date: Sun, 23 Jun 2024 04:01:57 +0000
Message-ID: <321226.c2184495718@nixpkgs.nixlore.dev>
In-Reply-To: <321226@nixpkgs.nixlore.dev>
References: <321226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321226#issuecomment-2184495718
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS you can override the build directory to be one that isn't tmpfs backed, so disk space rather than memory becomes the limit.

```
systemd.services.nix-daemon.serviceConfig.Environment = "TMPDIR=/swap/build";
```
