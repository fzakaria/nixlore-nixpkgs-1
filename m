From: "erolm-a" <erolm-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 18 Aug 2026 10:19:01 +0000
Message-ID: <363068.c5326811252@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5326811252
X-GitHub-Login: erolm-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that actually QT plugins can be added statically: https://doc.qt.io/qt-6/plugins-howto.html#static-plugins ; to be clear, static here only means "not dynamically looked up", not "statically linked", right? it also seems like it does not exclude plugins from being dynamically loaded later, just that a core set is specified at linking time.

This won't solve the issues with all other assets, but I am not sure we need plugins in the first place when we can just add more derivation flags like we do for all other non-qt packages. What are your thoughts @K900 ?
