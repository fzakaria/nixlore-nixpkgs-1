From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Geoclue2 should enable services.avahi
Date: Wed, 24 Jul 2024 16:35:14 +0000
Message-ID: <329522.c2248455220@nixpkgs.nixlore.dev>
In-Reply-To: <329522@nixpkgs.nixlore.dev>
References: <329522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329522#issuecomment-2248455220
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the fix is one line, I added it to https://github.com/NixOS/nixpkgs/pull/329654 although the PR is unrelated. Note that since `enableNmea` is enabled by default, this now pulls in avahi even though avahi isn't necessary for most of the providers (definitely not wifi and static, I haven't tested the others). I consider this minor since someone concerned with minimalism can always disable this with `enableNmea = false`. We don't have the granularity to know whether `enableNmea` was explicitly enabled anyways.

@SrTobi to be clear your provider is NMEA, correct?
