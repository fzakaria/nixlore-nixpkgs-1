From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: only listen on ipv6 if enabled
Date: Sun, 08 Jun 2025 13:09:55 +0000
Message-ID: <410501.c2954070379@nixpkgs.nixlore.dev>
In-Reply-To: <410501@nixpkgs.nixlore.dev>
References: <410501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410501#issuecomment-2954070379
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I don't use ipv6, i don't really see the point of having an extra socket open. This uses minimal more resources and also increases attack surface even do kernel should discard all ipv6 packages. Also most other services disable the ipv6 listener if it's disabled.
