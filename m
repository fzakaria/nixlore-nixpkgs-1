From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clamav: use StateDirectory to ensure creation
Date: Mon, 20 Nov 2023 08:34:09 +0000
Message-ID: <268506.c1818454371@nixpkgs.nixlore.dev>
In-Reply-To: <268506@nixpkgs.nixlore.dev>
References: <268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268506#issuecomment-1818454371
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upon testing I realised that clamav-daemon also needs RuntimeDirectory.
I've added it to clamav-freshclam as well to keep the config exactly like it was before.
(we can remove it in another PR of course).
I've just tested this and it worked perfectly.
I had to `systemctl restart clamav-daemon` for the changes to actually take effect though.
