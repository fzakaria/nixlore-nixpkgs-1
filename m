From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager ensureProfiles not working with many entries during boot
Date: Sat, 16 Mar 2024 15:44:00 +0000
Message-ID: <296450.c2002024989@nixpkgs.nixlore.dev>
In-Reply-To: <296450@nixpkgs.nixlore.dev>
References: <296450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296450#issuecomment-2002024989
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stupid question, try adding
```nix
systemd.services.NetworkManager-ensure-profiles.after = [ "NetworkManager.service" ];
```
and see if that fixes your problem.
