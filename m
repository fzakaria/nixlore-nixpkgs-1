From: "stefan-wltr" <stefan-wltr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kmail "Unable to obtain agent type ''."
Date: Sun, 07 Jul 2024 21:16:48 +0000
Message-ID: <319785.c2212579511@nixpkgs.nixlore.dev>
In-Reply-To: <319785@nixpkgs.nixlore.dev>
References: <319785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319785#issuecomment-2212579511
X-GitHub-Login: stefan-wltr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that these Akonadi agents are just executables. `akonadictl status` lists the ones that you have installed. In my case, `akonadi_maildir_resource` was missing. It is provided by `pkgs.kdePackages.kdepim-runtime`. After adding it and restarting Akonadi, KMail opened without the error.

Maybe the problem is then that `kdepim-runtime` is not automatically installed together with `kmail`.
