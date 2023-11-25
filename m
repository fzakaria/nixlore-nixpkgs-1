From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Sat, 25 Nov 2023 04:12:03 +0000
Message-ID: <269518.c1826208774@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-1826208774
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for the help, I was planning on looking at this eventually but forgot lol.
1. The [second rule](https://github.com/NixOS/nixpkgs/pull/265056/commits/71717ff114eec1429bf0c7ad95b3175f3f28cf10#diff-5276b4aab67c7d0921968cda3c904b06300cdab0f5632fb57308762bc3e6f86bR38) (so others can follow) was included as part of the [upstream requirements](https://github.com/jersou/mouse-actions#requirement-), specifically "To use the main feature "grab event", you need to have the read&write permission on `/dev/input/event*`." Interesting that you can run it without that- maybe I didn't do thorough testing.
2. Instead of requiring users to manually add this package to `services.udev.packages` you should probably write a module [like mine](https://github.com/NixOS/nixpkgs/pull/265056/commits/71717ff114eec1429bf0c7ad95b3175f3f28cf10#diff-4feb38f0912e4e082f731b5a02366370598b93d44774688a7ad902e2c47445b4) which does it for them on `enable = true;`. This has precendent in the package [glasgow](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/hardware/glasgow.nix#L20).
