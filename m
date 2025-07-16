From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Wed, 16 Jul 2025 02:22:00 +0000
Message-ID: <345590.c3076499507@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-3076499507
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still having trouble with orca. 
This lets the app run for me (unstable nixos, wayland, plasma 6.4, nvidia): 
`__GLX_VENDOR_LIBRARY_NAME=mesa __EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json LC_ALL=en_US.UTF-8 QT_QPA_PLATFORM=xcb strace orca-slicer` 

But i still get the IP crash. 

Strace gives the following, but Im not really sure how to read it: 

```
read(5, "\1\0\0\0\0\0\0\0", 8)          = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
recvmsg(4, {msg_namelen=0}, 0)          = -1 EAGAIN (Resource temporarily unavailable)
ppoll([{fd=4, events=POLLIN}, {fd=5, events=POLLIN}, {fd=12, events=POLLIN}, {fd=31, events=POLLIN}, {fd=35, events=POLLIN}, {fd=38, events=POLLIN}, {fd=39, events=POLLIN}, {fd=41, events=POLLIN}], 8, {tv_sec=1, tv_nsec=362693000}, NULL, 8) = 1 ([{fd=5, revents=POLLIN}], left {tv_sec=1, tv_nsec=362692640})
read(5, "\1\0\0\0\0\0\0\0", 8)          = 8
recvmsg(4, {msg_namelen=0}, 0)          = -1 EAGAIN (Resource temporarily unavailable)
ppoll([{fd=4, events=POLLIN}, {fd=5, events=POLLIN}, {fd=12, events=POLLIN}, {fd=31, events=POLLIN}, {fd=35, events=POLLIN}, {fd=38, events=POLLIN}, {fd=39, events=POLLIN}, {fd=41, events=POLLIN}], 8, {tv_sec=1, tv_nsec=362668000}, NULL, 8) = 1 ([{fd=5, revents=POLLIN}], left {tv_sec=1, tv_nsec=357788838})
read(5, "\1\0\0\0\0\0\0\0", 8)          = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
rt_sigaction(SIGSEGV, {sa_handler=SIG_DFL, sa_mask=~[RTMIN RT_1], sa_flags=SA_RESTORER, sa_restorer=0x7fdcbc4419c0}, NULL, 8) = 0
rt_sigreturn({mask=[]})                 = 269008912
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
+++ killed by SIGSEGV (core dumped) +++
zsh: segmentation fault (core dumped)  __GLX_VENDOR_LIBRARY_NAME=mesa __EGL_VENDOR_LIBRARY_FILENAMES= LC_ALL= =xcb  
```

Edit; IP crash fixed by adding `:7125` to my printer address configs. Can't view the status in orca, but still in the browser, and i can send files from orca so its okey.
