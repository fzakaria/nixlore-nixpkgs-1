From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape segmentation fault when exporting to PNG
Date: Wed, 20 Dec 2023 13:52:53 +0000
Message-ID: <274240.c1864513531@nixpkgs.nixlore.dev>
In-Reply-To: <274240@nixpkgs.nixlore.dev>
References: <274240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274240#issuecomment-1864513531
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure this is the same problem, since the original trace as well as mine seem to crash in different places.
If I read this correctly, the crash is somewhere in glibc or libgtk?

```
 0# Inkscape::Application::crash_handler(int) in /nix/store/jwd27mr6ja01xb14gsc9297xg1w515c6-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
 1# 0x00007F2F7FE55A70 in /nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib/libc.so.6
 2# 0x00007F2F808CA9DA in /nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38/lib/libgtk-3.so.0
 3# 0x00007F2F80C15FEF in /nix/store/b58rkvfpkhw66jj6njc5d5xw6hyywfly-gtk+3-3.24.38/lib/libgtk-3.so.0
 4# 0x00007F2F824C9863 in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
 5# 0x00007F2F824CA663 in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
 6# 0x00007F2F8253276C in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
 7# 0x00007F2F824C9863 in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
 8# 0x00007F2F824CA663 in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
 9# 0x00007F2F82526202 in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
10# 0x00007F2F824C9863 in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
11# 0x00007F2F824C9899 in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
12# 0x00007F2F82321F8B in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libglib-2.0.so.0
13# 0x00007F2F82324FF7 in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libglib-2.0.so.0
14# g_main_context_iteration in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libglib-2.0.so.0
15# g_application_run in /nix/store/2if9iy5cy0bicwafllpa2aiq30v26app-glib-2.78.1/lib/libgio-2.0.so.0
16# main in inkscape
17# 0x00007F2F7FE3FFCE in /nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib/libc.so.6
18# __libc_start_main in /nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27/lib/libc.so.6
19# _start in inkscape
```
