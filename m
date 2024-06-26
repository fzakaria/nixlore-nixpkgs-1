From: "Mojken" <Mojken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent-nox: missing meta.mainProgram
Date: Wed, 26 Jun 2024 08:32:19 +0000
Message-ID: <322456.c2191125450@nixpkgs.nixlore.dev>
In-Reply-To: <322456@nixpkgs.nixlore.dev>
References: <322456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322456#issuecomment-2191125450
X-GitHub-Login: Mojken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As qbittorrent has three varients in nixpkgs (`qbittorrent-nox`, `qbittorrent-qt` and `qbittorrent`). I'm not sure what one we want to specify as the actual main program. We could use the same logic we use to separate the pnames.

Oh, wow, I didn't even notice they were the same package. I mean, we should be able to figure it out using something like `qbittorrent${lib.optionalString (!guiSupport) "-nox"}`, right? Maybe something extra for -qt as well?

EDIT: Oh and that's exactly what you've done, too. Gotta read before I write. My bad!
