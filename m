From: "Cu3PO42" <Cu3PO42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using SDDM with custom themes
Date: Fri, 19 Apr 2024 15:08:18 +0000
Message-ID: <292761.c2066775598@nixpkgs.nixlore.dev>
In-Reply-To: <292761@nixpkgs.nixlore.dev>
References: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761#issuecomment-2066775598
X-GitHub-Login: Cu3PO42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are experiencing this issue likely because Plasma 6 sets `services.displayManager.sddm.extraPackages` and includes Qt6 packages. If you set that option to `mkForce []`, the error would likely disappear. Of course other issues might crop up if you were implicitly relying on those packages existing.
