From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gst-devtools
Date: Mon, 05 May 2025 17:45:23 +0000
Message-ID: <404300.c2851837077@nixpkgs.nixlore.dev>
In-Reply-To: <404300@nixpkgs.nixlore.dev>
References: <404300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404300#issuecomment-2851837077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the diffoscope report, the different order of [static files](https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/d71d26d901be436dd7248877d414a47e551152b6/subprojects/gst-devtools/dots-viewer/build.rs) in `strings` might by caused by [non-deterministic iteration order](https://doc.rust-lang.org/std/fs/fn.read_dir.html#platform-specific-behavior) in
 https://github.com/static-files-rs/static-files/blob/bac6352faddffdc36d96cac04b4115dfd6f2f35e/src/mods/resource.rs#L141

I would prefer to keep the tool even at the cost of non-reproducibility.
