From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: realmd
Date: Sat, 06 Apr 2024 12:29:38 +0000
Message-ID: <302069.c2041069626@nixpkgs.nixlore.dev>
In-Reply-To: <302069@nixpkgs.nixlore.dev>
References: <302069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302069#issuecomment-2041069626
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, we cannot build `realmd` documentation at the moment.

`realmd` uses gdbus-codegen (from `glib`), which is itself based on `xmlto`, and does not work in offline mode at this time.

gdbus-codegen generates docbook XML files using online docbook DTD and XSL URLs (http://www.oasis-open.org/docbook or http://docbook.sourceforge.net).

A resolution could be to add an offline mode to these packages: https://github.com/NixOS/nixpkgs/pull/301631
