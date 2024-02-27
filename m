From: "haakemon" <haakemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Plasticity
Date: Tue, 27 Feb 2024 19:53:00 +0000
Message-ID: <290204.c1967485967@nixpkgs.nixlore.dev>
In-Reply-To: <290204@nixpkgs.nixlore.dev>
References: <290204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290204#issuecomment-1967485967
X-GitHub-Login: haakemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imadnyc Thanks for looking into this!

I did a quick test by checking out your PR, and the app runs but I get severe framedrops when rotating/moving the camera (from 240fps when idling, down to 7-20 when moving the camera, thus making the app barely usable). Not sure what the cause might be...

My system is running AMD Ryzen 9 5950X and AMD Radeon RX 6900 XT.

I have only tried running the application on Windows previously, and I have no issues there. It could of course be an issue with my NixOS setup though, but I havent experienced issues in other apps...

When running the app, I get some errors. They dont mean much to me, but perhaps it tells you something? Or perhaps this is something for the Plasticity devs?

Terminal output
<pre>
❯ ./Plasticity
20:35:53.349 › MAIN: Process starting...
20:35:53.356 › MAIN: Application version 1.4.15
20:35:53.356 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/3ef923b7-e4f1-482e-98bc-2f884d67c210
20:35:53.416 › MAIN: App ready
[6509:0227/203553.418594:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[6509:0227/203553.418688:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[6509:0227/203553.418725:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[6509:0227/203553.418798:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[6509:0227/203553.418831:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[6509:0227/203553.418858:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[6509:0227/203553.418883:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[6509:0227/203553.420865:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[6523:0227/203553.437905:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[6523:0227/203553.437972:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[6523:0227/203553.438000:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[6523:0227/203553.438065:ERROR:angle_platform_impl.cc(43)] Display.cpp:977 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[6523:0227/203553.438099:ERROR:gl_surface_egl.cc(852)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[6523:0227/203553.438125:ERROR:gl_surface_egl.cc(1489)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[6523:0227/203553.438148:ERROR:gl_ozone_egl.cc(21)] GLSurfaceEGL::InitializeOneOff failed.
[6523:0227/203553.438926:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
20:35:53.628 › RENDER: Process starting...
20:35:53.637 › RENDER: License validity: true
20:35:53.786 › RENDER: ... Process started
20:35:53.850 › MAIN: Main window loaded
[6530:0227/203554.247169:ERROR:gl_utils.cc(319)] [.WebGL-0x1e5000cd2900]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[6530:0227/203557.241797:ERROR:gl_utils.cc(319)] [.WebGL-0x1e5000cd2900]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[6530:0227/203557.266126:ERROR:gl_utils.cc(319)] [.WebGL-0x1e5000cd2900]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels
[6530:0227/203557.396972:ERROR:gl_utils.cc(319)] [.WebGL-0x1e5000cd2900]GL Driver Message (OpenGL, Performance, GL_CLOSE_PATH_NV, High): GPU stall due to ReadPixels (this message will no longer repeat)
</pre>
