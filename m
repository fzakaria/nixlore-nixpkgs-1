From: "comfysage" <comfysage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Fri, 14 Jun 2024 13:41:54 +0000
Message-ID: <319809.c2168082556@nixpkgs.nixlore.dev>
In-Reply-To: <319809@nixpkgs.nixlore.dev>
References: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809#issuecomment-2168082556
X-GitHub-Login: comfysage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the file exist though? What is supposed to create it?

when the service starts it's supposed to look for the file and source it. if it does not exist it should NOT error since the flag `--ignore` is given.
the file is created by the `ExecStop` field which stores the current state in the file (on shutdown).
