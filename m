From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Fri, 07 Jun 2024 03:49:01 +0000
Message-ID: <317737.rc1630610817@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1630555053@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1630555053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1630610817
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,13 +1,164 @@
> [...]
> +-    gstsouphttpsrc_shared = shared_library('gstsoup',
> +-      c_args : soup_library_c_args,
> +-      dependencies : soup_library_deps,
> +-      kwargs: soup_library_kwargs,
> +-    )
> +-  endif
> ++endif
> ++if default_library in ['shared', 'both']

It’s set on line 133 of the patch. Might be more obvious if I switch the `if host_system != 'linux'` lines to `if false`.
