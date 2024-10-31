From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: adb debugging in the browser is broken
Date: Thu, 31 Oct 2024 20:14:17 +0000
Message-ID: <352417.c2450735014@nixpkgs.nixlore.dev>
In-Reply-To: <352417@nixpkgs.nixlore.dev>
References: <352417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352417#issuecomment-2450735014
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can fix this short of making every instance of firefox run inside of an FHS container and I don't think it's reasonable to do that.

The firefox should not ship a dynamically linked binary; that's not in any way portable. I see that as a bug in their field.

You could run firefox inside of an fhsenv such as `steam-run{,-free}` yourself though or use nix-ld.
