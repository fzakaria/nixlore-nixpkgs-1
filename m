From: "discapes" <discapes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Thu, 04 Jul 2024 07:26:32 +0000
Message-ID: <274554.c2208296351@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2208296351
X-GitHub-Login: discapes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird @auroraanna OMG I finally solved it. Use ADW_DISABLE_PORTAL=1 . The reason that libadwaita wasn't dark was that it tried to get the color scheme from a desktop portal, which would require even more tweaking to return dark. ADW_DISABLE_PORTAL makes it read gsettings. And you don't even need to add the gsettings schema to XDG_DATA_DIRS.
