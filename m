From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gst-plugins-good is missing soup, needed for radiotray-ng
Date: Mon, 04 Dec 2023 23:48:52 +0000
Message-ID: <271960.c1839751921@nixpkgs.nixlore.dev>
In-Reply-To: <271960@nixpkgs.nixlore.dev>
References: <271960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271960#issuecomment-1839751921
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes the problem for `radiotray-ng`, thanks.
> 
> Does this mean that `gst_all_1.gst-plugins-good` is OK?

not really, in my opinion as it doesn't work out of the box. there was a PR to partially fix gstreamer https://github.com/NixOS/nixpkgs/pull/264293 but seems like it was missing glib-networking and didn't want to add it for some reason and was abandoned.

if the gstreamer pkg isn't modified then adding glib-networking and libsoup to the ld_library_path is a work around.
