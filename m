From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonarr: upgrade to dotnet 8 and 4.0.11.2680 -> 4.0.12.2823
Date: Fri, 07 Feb 2025 10:45:15 +0000
Message-ID: <380045.c2642566246@nixpkgs.nixlore.dev>
In-Reply-To: <380045@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045#issuecomment-2642566246
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build seems to be failing on darwin, will investigate what's up with that.

Edit: Disabled the failing test `NzbDrone.Common.Test.ServiceFactoryFixture.event_handlers_should_be_unique` on darwin. It fails with

> Access to the path /var/empty/Library/Application Support/Sonarr is denied

which unfortunately doesn't seem to be fixed by `writableTmpDirAsHomeHook`.
