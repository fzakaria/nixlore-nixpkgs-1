From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: missing systemd-sysupdated service
Date: Fri, 27 Jun 2025 12:18:57 +0000
Message-ID: <420485.c3012834876@nixpkgs.nixlore.dev>
In-Reply-To: <420485@nixpkgs.nixlore.dev>
References: <420485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420485#issuecomment-3012834876
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to take care not to set `withSysupdated` for the minimal systemd (used for initrd) because `withSysupdate` is also not set by default on the minimal one and it would otherwise cause a build error.
