From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: build against sdl3
Date: Tue, 08 Apr 2025 14:26:12 +0000
Message-ID: <393673.c2786639238@nixpkgs.nixlore.dev>
In-Reply-To: <393673@nixpkgs.nixlore.dev>
References: <393673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393673#issuecomment-2786639238
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld were you able to connect to an RDP server with this update? I got a seg fault but maybe it's only on my side.

```
[10:23:27:910] [78642:00013332] [WARN][com.freerdp.client.common.cmdline] - [freerdp_client_warn_experimental]: [experimental] /nix/store/88ywrmy8jnf60gws1s7ynmzr0d1931nj-freerdp-3.14.1/bin/sdl-freerdp client is currently experimental!
[10:23:27:910] [78642:00013332] [WARN][com.freerdp.client.common.cmdline] - [freerdp_client_warn_experimental]:  If problems occur please check https://github.com/FreeRDP/FreeRDP/issues for known issues or create a new one!
[10:23:27:910] [78642:00013332] [WARN][com.freerdp.client.common.cmdline] - [freerdp_client_warn_experimental]:  Developers hang out in https://matrix.to/#/#FreeRDP:matrix.org?via=matrix.org - don't hesitate to ask some questions. (replies might take some time depending on your timezone)
[10:23:28:963] [78642:00013336] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x3369ae20]: *************************************************
[10:23:28:963] [78642:00013336] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x3369ae20]: This build is using [runtime-check] build options:
[10:23:28:963] [78642:00013336] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x3369ae20]: * 'WITH_VERBOSE_WINPR_ASSERT=ON'
[10:23:28:963] [78642:00013336] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x3369ae20]:
[10:23:28:963] [78642:00013336] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x3369ae20]: [runtime-check] build options might slow down the application
[10:23:28:963] [78642:00013336] [WARN][com.freerdp.core.rdp] - [log_build_warn][0x3369ae20]: *************************************************
[10:23:28:990] [78642:00013332] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] OpenGL shaders: ENABLED
[10:23:28:991] [78642:00013332] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] Created renderer: opengl
[10:23:28:013] [78642:00013336] [WARN][com.freerdp.core.nego] - [nego_process_negotiation_failure]: Error: SSL_NOT_ALLOWED_BY_SERVER
[10:23:28:058] [78642:00013336] [WARN][com.freerdp.core.nego] - [nego_process_negotiation_failure]: Error: SSL_NOT_ALLOWED_BY_SERVER
[10:23:28:118] [78642:00013332] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] OpenGL shaders: ENABLED
[10:23:28:118] [78642:00013332] [INFO][com.freerdp.client.SDL] - [winpr_LogOutputFunction]: [SDL_LOG_CATEGORY_RENDER] Created renderer: opengl
[10:23:28:282] [78642:00013336] [WARN][com.freerdp.core.connection] - [rdp_client_connect_auto_detect]: expected messageChannelId=1008, got 1003
[10:23:28:282] [78642:00013336] [WARN][com.freerdp.core.license] - [license_read_binary_blob_data]: license binary blob::type BB_CERTIFICATE_BLOB, length=0, skipping.
[10:23:28:326] [78642:00013336] [WARN][com.freerdp.core.license] - [license_read_binary_blob_data]: license binary blob::type BB_ERROR_BLOB, length=0, skipping.
[10:23:28:397] [78642:00013336] [WARN][com.freerdp.core.connection] - [rdp_client_connect_auto_detect]: expected messageChannelId=1008, got 1003
[10:23:28:401] [78642:00013336] [INFO][com.freerdp.gdi] - [gdi_init_ex]: Local framebuffer format  PIXEL_FORMAT_BGRA32
[10:23:28:401] [78642:00013336] [INFO][com.freerdp.gdi] - [gdi_init_ex]: Remote framebuffer format PIXEL_FORMAT_BGRA32
[10:23:28:401] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [fatal_handler]: Caught signal 'Segmentation fault' [11]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 0: dli_fname=/nix/store/88ywrmy8jnf60gws1s7ynmzr0d1931nj-freerdp-3.14.1/bin/../lib/libwinpr3.so.3 [0x7faecb8a6000], dli_sname=(null) [(nil)]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 1: dli_fname=/nix/store/88ywrmy8jnf60gws1s7ynmzr0d1931nj-freerdp-3.14.1/bin/../lib/libwinpr3.so.3 [0x7faecb8a6000], dli_sname=winpr_log_backtrace_ex [0x7faecb9228f0]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 2: dli_fname=/nix/store/88ywrmy8jnf60gws1s7ynmzr0d1931nj-freerdp-3.14.1/bin/../lib/libfreerdp3.so.3 [0x7faecba00000], dli_sname=(null) [(nil)]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 3: dli_fname=/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 [0x7faecb200000], dli_sname=(null) [(nil)]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 4: dli_fname=/nix/store/88ywrmy8jnf60gws1s7ynmzr0d1931nj-freerdp-3.14.1/bin/../lib/libfreerdp3.so.3 [0x7faecba00000], dli_sname=gdi_send_suppress_output [0x7faecba7c710]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 5: dli_fname=/nix/store/88ywrmy8jnf60gws1s7ynmzr0d1931nj-freerdp-3.14.1/bin/sdl-freerdp [0x400000], dli_sname=(null) [(nil)]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 6: dli_fname=/nix/store/88ywrmy8jnf60gws1s7ynmzr0d1931nj-freerdp-3.14.1/bin/sdl-freerdp [0x400000], dli_sname=(null) [(nil)]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 7: dli_fname=/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 [0x7faecb200000], dli_sname=(null) [(nil)]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 8: dli_fname=/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6 [0x7faecb200000], dli_sname=__libc_start_main [0x7faecb22a230]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 9: dli_fname=/nix/store/88ywrmy8jnf60gws1s7ynmzr0d1931nj-freerdp-3.14.1/bin/sdl-freerdp [0x400000], dli_sname=(null) [(nil)]
[10:23:28:402] [78642:00013332] [ERROR][com.freerdp.utils.signal] - [winpr_log_backtrace_ex]: 10: unresolvable, address=(nil)
fish: Job 1, '/nix/store/88ywrmy8jnf60gws1s7y…' terminated by signal SIGSEGV (Address boundary error)
```
