From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: add warning for startx
Date: Wed, 12 Jun 2024 06:38:43 +0000
Message-ID: <310880.c2162222063@nixpkgs.nixlore.dev>
In-Reply-To: <310880@nixpkgs.nixlore.dev>
References: <310880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310880#issuecomment-2162222063
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper solution would probably be replacing the startx script, which is recommended anyway, with one we generate from NixOS that include all the proper bits (like updating the systemd environment, etc.). I don't have time to work on such a big change, though.

For now I think we can drop the warning and maybe replace it with a runtime error if DISPLAY is missing before starting the service. If that's indeed what happened...

Was xss-lock the only service you couldn't get to work? I think that without importing those variables all user services that need X11 will not start.
