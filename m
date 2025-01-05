From: "DasenB" <DasenB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD v1.0.0 fails to start - segmentation fault
Date: Sun, 05 Jan 2025 09:40:14 +0000
Message-ID: <366299.c2571564435@nixpkgs.nixlore.dev>
In-Reply-To: <366299@nixpkgs.nixlore.dev>
References: <366299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366299#issuecomment-2571564435
X-GitHub-Login: DasenB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested some more applications that have the same problem. All crash without gdb but can be executed with gdb. When doing this for `orca-slicer` it eventually also segfaults from within gdb. This is the backtrace:

```
0x00007fffe7caf6b6 in ppoll () from /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6
(gdb) backtrace
#0  0x00007fffe7caf6b6 in ppoll () from /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6
#1  0x00007fffecd0d763 in g_main_context_iterate_unlocked.isra () from /nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib/libglib-2.0.so.0
#2  0x00007fffecd0e0df in g_main_loop_run () from /nix/store/26hcp8h792wl0h52c5r94qakhvk6q717-glib-2.82.1/lib/libglib-2.0.so.0
#3  0x00007fffed41456d in gtk_main () from /nix/store/8cw08cgb87bpyzbqrk9pwb1fj7lfyxql-gtk+3-3.24.43/lib/libgtk-3.so.0
#4  0x00007fffef570555 in wxGUIEventLoop::DoRun() () from /nix/store/r2xw2lzgn96hsfq4b8qb0i078bgphbi6-wxwidgets-3.1.7/lib/libwx_gtk3u_core-3.1.so.7
#5  0x00007fffefcd5d8d in wxEventLoopBase::Run() () from /nix/store/r2xw2lzgn96hsfq4b8qb0i078bgphbi6-wxwidgets-3.1.7/lib/libwx_baseu-3.1.so.7
#6  0x00007fffefca992b in wxAppConsoleBase::MainLoop() () from /nix/store/r2xw2lzgn96hsfq4b8qb0i078bgphbi6-wxwidgets-3.1.7/lib/libwx_baseu-3.1.so.7
#7  0x00007fffefd187c7 in wxEntry(int&, wchar_t**) () from /nix/store/r2xw2lzgn96hsfq4b8qb0i078bgphbi6-wxwidgets-3.1.7/lib/libwx_baseu-3.1.so.7
#8  0x00000000013f8bcb in Slic3r::GUI::GUI_Run(Slic3r::GUI::GUI_InitParams&) ()
#9  0x00000000008cd51b in Slic3r::CLI::run(int, char**) ()
#10 0x0000000000833804 in main ()
```
