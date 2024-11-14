From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangayomi: init at 0.3.55
Date: Thu, 14 Nov 2024 21:16:58 +0000
Message-ID: <286512.c2477425876@nixpkgs.nixlore.dev>
In-Reply-To: <286512@nixpkgs.nixlore.dev>
References: <286512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286512#issuecomment-2477425876
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't update the package to `0.3.65`, because of build errors related to using `webkitgtk_4_0`

Error:
<pre>
[        ] FAILED: plugins/desktop_webview_window/CMakeFiles/desktop_webview_window_plugin.dir/webview_window.cc.o
[  +18 ms] /nix/store/qajfjv5lnfys2ykm0ggkr4lnnkvgs10r-clang-wrapper-18.1.8/bin/clang++ -DAPPLICATION_ID=\"com.kodjodevf.mangayomi\" -DFLUTTER_PLUGIN_IMPL -DNDEBUG -Ddesktop_webview_window_plugin_EXPORTS -I/build/source/linux/flutter/ephemeral -isystem /nix/store/slm7mb2626vbl9qwq9cgp1ix6szcyqvw-gtk+3-3.24.43-dev/include/gtk-3.0 -isystem /nix/store/59knjxjaqd279yp8z8miw2kis2szql9n-at-spi2-core-2.54.0-dev/include/atk-1.0 -isystem /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0 -isystem /nix/store/ipqijizc7rqsxifxc6ky16hr5l0hpls2-glib-2.82.1/lib/glib-2.0/include -isystem /nix/store/56888ikq130wkwzg8jdm40r3787ysqgd-cairo-1.18.2-dev/include/cairo -isystem /nix/store/l1shggh8syl6kra49whf8mpjhhd73360-freetype-2.13.3-dev/include/freetype2 -isystem /nix/store/wmbg435clgdlqn4rrn8h5f4jhmhbk24f-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -isystem /nix/store/774vgpw939f69xb47f2wz31j6di094bp-pango-1.54.0-dev/include/pango-1.0 -isystem /nix/store/sv5fvv7pimim1z48yyy4fs0amr93qg4q-harfbuzz-9.0.0-dev/include/harfbuzz -isystem /nix/store/6z58p7klc803g18fclhl230n36k5ilhk-webkitgtk-2.46.3+abi=4.0-dev/include/webkitgtk-4.0 -isystem /nix/store/d3xfinmn9xj5gr6hvkbm1xiam30pr3b4-libsoup-2.74.3-dev/include/libsoup-2.4 -isystem /nix/store/xrjakm88sn8q139d5m5jknf7yhyavb53-libX11-1.8.10-dev/include -isystem /nix/store/dx8n1ab4h1gvzn17kpbyizgjr8hnsmf1-xorgproto-2024.1/include -isystem /nix/store/cir85maag3aj3sddq35y59m0wmcr50wk-zlib-1.3.1-dev/include -O3 -DNDEBUG -fPIC -fvisibility=hidden -Wall -Werror -O3 -pthread -MD -MT plugins/desktop_webview_window/CMakeFiles/desktop_webview_window_plugin.dir/webview_window.cc.o -MF plugins/desktop_webview_window/CMakeFiles/desktop_webview_window_plugin.dir/webview_window.cc.o.d -o plugins/desktop_webview_window/CMakeFiles/desktop_webview_window_plugin.dir/webview_window.cc.o -c /build/source/linux/flutter/ephemeral/.plugin_symlinks/desktop_webview_window/linux/webview_window.cc
[   +2 ms] /build/source/linux/flutter/ephemeral/.plugin_symlinks/desktop_webview_window/linux/webview_window.cc:313:20: error: no matching function for call to 'g_date_time_to_unix'
[        ]   313 |     auto expires = g_date_time_to_unix(soup_cookie_get_expires(cookie));
[        ]       |                    ^~~~~~~~~~~~~~~~~~~
[        ] /nix/store/1hhi03gg5jdb2fa5gb9ncklziczax741-glib-2.82.1-dev/include/glib-2.0/glib/gdatetime.h:272:25: note: candidate function not viable: no known conversion from 'SoupDate *' (aka '_SoupDate *') to 'GDateTime *' (aka '_GDateTime *') for 1st argument
[        ]   272 | gint64                  g_date_time_to_unix                             (GDateTime      *datetime);
[        ]       |                         ^                                                ~~~~~~~~~~~~~~~~~~~~~~~~
[        ] 1 error generated.
</pre>
