From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Thu, 09 Jan 2025 13:38:30 +0000
Message-ID: <337345.c2580187537@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2580187537
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Incidentally hardware.alsa.enablePersistence was removed without any warning.

Yes, sorry, I forgot about adding an `mkRemovedOptionModule` for it.
However ALSA has been broken after 24.05 anyway.

> However alsa is enabled along with the kernel regardless of this setting, am I wrong?

`hardware.alsa.enable` implies `hardware.alsa.enablePersistence`, if that's what you mean.

> This was a better naming in my opinion.

For only enabling alsa-store.service? Yes, but I don't think it's necessary now: when would you configure alsa but not save the card state on shutdown?
