From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Sun, 14 Apr 2024 08:59:49 +0000
Message-ID: <286587.c2053973458@nixpkgs.nixlore.dev>
In-Reply-To: <286587@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#issuecomment-2053973458
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed another discrepancy/omission in [`pam_systemd_loadkey(8)`](https://www.freedesktop.org/software/systemd/man/latest/pam_systemd_loadkey.html). Sometimes you have to use a different `keyname`, such as `fido2-pin`, `tpm2-pin` or `luks2-pin`. [This code](https://github.com/systemd/systemd/blob/ae9fd433d6e245677e6e916a3461be462362e7b8/src/cryptsetup/cryptsetup.c#L2391) has more details. I guess this PR should add an option for that.
