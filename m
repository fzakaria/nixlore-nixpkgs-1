From: "Multipixelone" <Multipixelone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: 0.9 -> 1.0rc1
Date: Tue, 30 Sep 2025 23:58:29 +0000
Message-ID: <381881.c3354166026@nixpkgs.nixlore.dev>
In-Reply-To: <381881@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881#issuecomment-3354166026
X-GitHub-Login: Multipixelone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change that needs to be made to get 1.0rc2 to build is to add:

``
    substituteInPlace OpenRGB.pro \
      --replace-fail "/etc/systemd/system" "$out/etc/systemd/system"
``

I'm not sure if this is the most idiomatic way to write this, so I am just leaving it here so someone with more knowledge can improve and add it to the PR once the full release is made upstream :-)
