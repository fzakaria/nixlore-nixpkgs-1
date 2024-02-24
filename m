From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/printers: fix empty ppdOptions
Date: Sat, 24 Feb 2024 20:49:38 +0000
Message-ID: <290240.c1962728429@nixpkgs.nixlore.dev>
In-Reply-To: <290240@nixpkgs.nixlore.dev>
References: <290240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290240#issuecomment-1962728429
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks fine but for some reason `nixosTests.printing-service` is failing after your change.
I compared the previous and current ensure-printers.service file and the only reason I can think of is that the arguments of `lpadmin` are in a different order. This normally shouldn't matter, though.
