From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: system.etc.overlay.enable make system unable to login after reboot
Date: Mon, 26 Aug 2024 08:12:36 +0000
Message-ID: <337226.c2309614128@nixpkgs.nixlore.dev>
In-Reply-To: <337226@nixpkgs.nixlore.dev>
References: <337226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337226#issuecomment-2309614128
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected and somewhat intended. There is no mechanism to transfer state from the old /etc mechansim to the overlay. You can somewhat cricumvent this by setting your user password via `initialHashedPassword` or `hashedPassword` but this still won't necessarily transfer all possible state you have on /etc.

I currently do not plan to build such a mechanism either.
