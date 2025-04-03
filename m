From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/service.sunshine: Sunshine service fails with "Failed at step EXEC spawning /bin/sleep: No such file or directory"
Date: Thu, 03 Apr 2025 13:11:29 +0000
Message-ID: <395748.c2775743995@nixpkgs.nixlore.dev>
In-Reply-To: <395748@nixpkgs.nixlore.dev>
References: <395748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395748#issuecomment-2775743995
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only occasion of `/bin/sleep` I find is [in sunshine's systemd service itself](https://github.com/LizardByte/Sunshine/blob/master/packaging/linux/sunshine.service.in#L8). The [package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/su/sunshine/package.nix) itself is declared, here, a fix shouldn't be too hard, I think we can just add another `--replace-fail` there. PR coming shortly.
