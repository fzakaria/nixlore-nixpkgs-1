From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Tue, 10 Sep 2024 18:13:16 +0000
Message-ID: <341028.c2341681409@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2341681409
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwayland isn't the only plugin useful for a wide range of apps. For instance, kimageformats is such. And there are likely many others.

IMO, the right way would be to have Qt plugins configurable via a NixOS module, to have global set of plugins for any application, just like Qt expects it to be.

Also, #333012 doesn't look like a real bug: Qt is supposed to fallback to xcb. What happened perhaps is that the user sets `QT_QPA_PLATFORM=wayland` that force disables the fallback, yet doesn't add qtwayland to systemPackages. That's a user fault IMO.
