From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Mon, 10 Jun 2024 00:37:08 +0000
Message-ID: <317737.rc1632453151@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1632436792@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1632436792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1632453151
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,8 +1,99 @@
> [...]
> + #define LOAD_SYMBOL(name) G_STMT_START {                                \
> +     if (!g_module_symbol (module, G_STRINGIFY (name), (gpointer *) &G_PASTE (vtable->_, name))) { \
> +@@ -156,7 +162,46 @@ gst_soup_load_library (void)
> +   GST_DEBUG_CATEGORY_INIT (gst_soup_debug, "soup", 0, "soup");
> + #endif
> + 
> +-#ifdef HAVE_RTLD_NOLOAD
> ++#if defined(__APPLE__)

Upstream removed support for dynamically loading libsoup on non-Linux platforms under the assumption only Linux distributions ship both libsoup 2 and libsoup 3. While that’s true (more or less) of Homebrew and MacPorts, nixpkgs is still shipping both even on Darwin.

I plan to try to upstream this patch after the Glib patch is merged, but there’s no guarantee they’ll accept it.

> Is it possible to split it into an upstreamable part and keep only a small patch that substitutes path?

Just to make sure I’m understanding correctly: keep `souploader.diff` as-is (with the substitution patch) and provide a separate patch with the changes I plan to upstream (after the Glib patch is merged)?
