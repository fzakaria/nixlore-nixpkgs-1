From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-03-27 -> 0-unstable-2025-05-07
Date: Wed, 07 May 2025 04:55:30 +0000
Message-ID: <403413.c2857046739@nixpkgs.nixlore.dev>
In-Reply-To: <403413@nixpkgs.nixlore.dev>
References: <403413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403413#issuecomment-2857046739
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we somehow promote in the package description a little better, that just adding this to `environment.packages` isn't suffice to make this work?
There are three solutions to this:
- add `fonts.fontDir.enable = true`
- use the `programs.ladybird.enable = true;`
- use this pipeline (e.g. when running from a nix-shell) `XDG_DATA_DIRS="$XDG_DATA_DIRS:""`fc-list | cut -d: -f1 | xargs dirname | sort | uniq | sed 's/fonts\/.*$//' | paste -sd:`" Ladybird`
