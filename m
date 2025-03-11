From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] maintainers/scripts/update: Allow updating in (reverse) topological order
Date: Tue, 11 Mar 2025 09:44:44 +0000
Message-ID: <386490.c2713388081@nixpkgs.nixlore.dev>
In-Reply-To: <386490@nixpkgs.nixlore.dev>
References: <386490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386490#issuecomment-2713388081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Examples of where reverse topological order failed in https://github.com/NixOS/nixpkgs/pull/386514 due to bumped min version in the dependent:


- libadwaita
  - snapshot
  - gnome-calendar
  - gnome-maps
- gtk4
  - g-i-s
  - x-d-p-g
  - gtksourceview_5
  - gtkmm4
- glib
  - glibmm
  - gvfs
- vte
  - gnome-terminal
- e-d-s:
  - evo

Not much we can do about that without analysing sources or build outputs.

----

Examples where the dependency was incorrectly detected:

- sysprof should come after glib (due to libsysprof-capture)

We could collect alternative attr names when uniqueing them but so far it has not been so common as to bother me into implementing that.
