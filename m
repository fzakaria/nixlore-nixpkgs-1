From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_godot=5F4_4.3-stable_=E2=86=92_4.4-stable?=
Date: Tue, 04 Mar 2025 19:02:59 +0000
Message-ID: <387021.c2698620875@nixpkgs.nixlore.dev>
In-Reply-To: <387021@nixpkgs.nixlore.dev>
References: <387021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387021#issuecomment-2698620875
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be able to try with my PR?

I test with this command `nix-build -E '(with import <nixpkgs> {}; godot_4.override { withX11 = false; withWayland = true; })'` (idk if this is the best way)
```nu
error: builder for '/nix/store/ci5r0cm36q29qd7zf84mv81m8kvvfwmn-godot4-4.3-stable.drv' failed with exit code 2;
       last 25 log lines:
       > [Initial build] Compiling modules/openxr/scene/openxr_composition_layer_quad.cpp ...
       > [Initial build] Compiling modules/openxr/scene/openxr_hand.cpp ...
       > [Initial build] Compiling modules/openxr/editor/openxr_action_editor.cpp ...
       > In file included from modules/openxr/openxr_api.cpp:53:
       > modules/openxr/extensions/platform/openxr_opengl_extension.h:71:16: error: 'XrGraphicsBindingOpenGLXlibKHR' does not name a type; did you mean 'XrGraphicsBindingOpenGLWaylandKHR'?
       >    71 |         static XrGraphicsBindingOpenGLXlibKHR graphics_binding_gl;
       >       |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                XrGraphicsBindingOpenGLWaylandKHR
       > [Initial build] Compiling modules/openxr/editor/openxr_action_map_editor.cpp ...
       > [Initial build] Compiling modules/openxr/editor/openxr_action_set_editor.cpp ...
       > [Initial build] Compiling modules/openxr/editor/openxr_editor_plugin.cpp ...
       > [Initial build] Compiling modules/openxr/editor/openxr_interaction_profile_editor.cpp ...
       > scons: *** [modules/openxr/openxr_api.linuxbsd.editor.x86_64.o] Error 1
       > In file included from modules/openxr/extensions/platform/openxr_opengl_extension.cpp:31:
       > modules/openxr/extensions/platform/openxr_opengl_extension.h:71:16: error: 'XrGraphicsBindingOpenGLXlibKHR' does not name a type; did you mean 'XrGraphicsBindingOpenGLWaylandKHR'?
       >    71 |         static XrGraphicsBindingOpenGLXlibKHR graphics_binding_gl;
       >       |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                XrGraphicsBindingOpenGLWaylandKHR
       > modules/openxr/extensions/platform/openxr_opengl_extension.cpp: In member function 'virtual void* OpenXROpenGLExtension::set_session_create_and_get_next_pointer(void*)':
       > modules/openxr/extensions/platform/openxr_opengl_extension.cpp:184:17: error: 'graphics_binding_gl' was not declared in this scope
       >   184 |         return &graphics_binding_gl;
       >       |                 ^~~~~~~~~~~~~~~~~~~
       > scons: *** [modules/openxr/extensions/platform/openxr_opengl_extension.linuxbsd.editor.x86_64.o] Error 1
       > scons: building terminated because of errors.
       > [Time elapsed: 00:02:14.83]
       For full logs, run 'nix log /nix/store/ci5r0cm36q29qd7zf84mv81m8kvvfwmn-godot4-4.3-stable.drv'.
```
Update:

This build with this command:
```nu
nix-build -E '(with import <nixpkgs> {}; godot_4.override { 
  withX11 = false; 
  withWayland = true;
}).overrideAttrs (oldAttrs: {
  sconsFlags = oldAttrs.sconsFlags ++ ["module_openxr_enabled=no"];
})'
```
but i've got this error:
```nu
●   /nix/store/sp6kfdnc96qp5rx6n7s6cxh50ja1nhc7-godot4-4.3-stable/bin/godot4
Godot Engine v4.3.stable.nixpkgs.77dcf97d8 - https://godotengine.org
libxkbcommon.so.0: cannot open shared object file: No such file or directory
WARNING: Can't load the XKBcommon library.
     at: init (platform/linuxbsd/wayland/wayland_thread.cpp:3682)
ERROR: Could not initialize the Wayland thread.
   at: DisplayServerWayland (platform/linuxbsd/wayland/display_server_wayland.cpp:1337)
ERROR: Can't create the Wayland display server.
   at: create_func (platform/linuxbsd/wayland/display_server_wayland.cpp:1311)
ERROR: Unable to create DisplayServer, all display drivers failed.
Use "--headless" command line argument to run the engine in headless mode if this is desired (e.g. for continuous integration).
   at: setup2 (main/main.cpp:2765)
```
Maybe is better if i move this to a new issue, what do you think?
