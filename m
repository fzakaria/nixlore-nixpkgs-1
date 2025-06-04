From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Wed, 04 Jun 2025 16:50:50 +0000
Message-ID: <360844.c2940738697@nixpkgs.nixlore.dev>
In-Reply-To: <360844@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#issuecomment-2940738697
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this PR reset the configuration of my Jellyseerr instance: in 4b21c0c436e5623ff096ff647c5e4dee50fd0197, the config dir changed from `/var/lib/jellyseerr` to `/var/lib/jellyseerr/config`, so when upgrading from NixOS 24.11 to 25.05, Jellyseer saw an empty directory, and assumed it was a new installation.

Stopping the service, and moving everything from `/var/lib/jellyseerr` into `/var/lib/jellyseerr/config` seems to have restored the data.
