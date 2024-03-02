From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Sat, 02 Mar 2024 08:19:53 +0000
Message-ID: <292632.c1974703505@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-1974703505
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there are actually multiple issues here. Most KDE applications pull their knowledge of currently available apps from a shared cache called sycoca (for SYstem COnfiguration CAche), which is maintained by KService. Unfortunately, it does not work correctly on NixOS for multiple reasons:

1. The cache can be rebuilt in-process, by each application, but the name and contents of the cache depend on XDG_DATA_DIRS, which is different for many processes due to wrappers, so we end up with multiple unrelated copies of the cache, each maintained by a different application, with a different view of things. This isn't _necessarily_ an issue when the cache is updated correctly, except wasting a whole bunch of cycles.
2. The cache is updated by checking the mtimes on the target files, which for us are always 0, so the cache is effectively never refreshed unless nuked entirely. The solution to that is probably to make KService actually walk up the path until it finds a symlink to the store, and then check the mtime of _that_, but that's an extremely invasive change.

https://github.com/NixOS/nixpkgs/pull/292748 should unblock us for now by restoring the nuke-all-sycoca activation script from Plasma 5, but we'll definitely want to look into some kind of a better solution going forward, and probably get upstream involved.
