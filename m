From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Wed, 13 Mar 2024 08:25:56 +0000
Message-ID: <281710.c1993804419@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-1993804419
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer @fazo96 How have you installed Firefox?

Was it by setting `programs.firefox.package`? Or rather, you wouldn't have inadvertently added `pkgs.firefox` (`pkgs.firefox-wayland` is just an alias to that) to `environment.systemPackages`, `users.users.<name>.packages`, or if using Home Manager, `home.packages` or `programs.firefox.package`, or installed it using `nix-env` or `nix-profile`?

If that's the case, `programs.firefox.nativeMessagingHosts.packages` won't apply to them, that option is only applied to the derivation at `programs.firefox.package`. You'd have to use `pkgs.firefox.override { nativeMessagingHosts = […]; }` instead, in those other cases.
