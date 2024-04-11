From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2024.2.1 -> 2024.3.1, bitwarden-desktop: 2024.3.0 -> 2024.4.1
Date: Thu, 11 Apr 2024 14:28:41 +0000
Message-ID: <302670.c2049825898@nixpkgs.nixlore.dev>
In-Reply-To: <302670@nixpkgs.nixlore.dev>
References: <302670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302670#issuecomment-2049825898
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that they added (without any documentation in the release notes) dependency on having a Secret Service available, which I did not. This manifested as more than just the account switcher not appearing, but vault sync was completely broken. Further, when making a Secret Service provider available, Bitwarden was *still* broken till I deleted the local Bitwarden appData.

Unfortunately I don’t think there’s much we can do about this. Upstream error handling in this scenario is awful.

Opened an upstream issue https://github.com/bitwarden/clients/issues/8695

2024.4.0 is also out, but really they only fixed an issue with one locale.
