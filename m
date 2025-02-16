From: "noah-thor" <noah-thor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Sun, 16 Feb 2025 05:17:00 +0000
Message-ID: <286672.c2661251504@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2661251504
X-GitHub-Login: noah-thor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure I will add some testing for this code path.

The original outcome was just to enable this systemd-boot feature without any modifications, aka `default @saved`. However this will lead to the last selected generation being the default boot option for next boot cycle. I could add logic similar to what @micha4w has shown, which updates the `@saved` EFI var to be the latest NixOS generation. Although I am not sure how people feel about editing EFI vars as part of the build.
