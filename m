From: "bodison" <bodison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zapzap: ZapZap 6.0.1.8 still crashes on start
Date: Mon, 07 Jul 2025 05:33:40 +0000
Message-ID: <423107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423107
X-GitHub-Login: bodison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Zapzap crashes on start (as described here https://github.com/NixOS/nixpkgs/issues/409148)

The suggested fix `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;` allows the application to start, but the GUI does not show.

### Steps to reproduce

```
nix-shell -p zapzap
zapzap
```

### Expected behaviour

Zapzap runs

### Screenshots

_No response_

### Relevant log output

```console
Argumento inválido ou ausente
XDG_SESSION_TYPE: wayland
INFO - Plataforma gráfica configurada: xcb
INFO - Escalonamento de tela configurado: 1.00
INFO - QTWEBENGINE_DICTIONARIES_PATH configurado: /usr/share/qt6/qtwebengine_dictionaries
Locale dir: /nix/store/yij4pwhmglxr2xk6cx14df26hl1l0w1b-zapzap-6.0.1.8/lib/python3.12/site-packages/zapzap/po
INFO - Configurações para QWebEngine: []
INFO - QT_SCALE_FACTOR_ROUNDING_POLICY configurado para RoundPreferFloor
GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
GLX: Failed to find frame buffer configuration.
Received signal 6
#0 0x7ff141e52f05 base::debug::CollectStackTrace()
#1 0x7ff141e36546 base::debug::StackTrace::StackTrace()
#2 0x7ff141e536f9 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7ff150e41470 (/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6+0x4146f)
#4 0x7ff150e99cdc __pthread_kill_implementation
#5 0x7ff150e413c6 __GI_raise
#6 0x7ff150e2893a __GI_abort
#7 0x7ff14fad431f qAbort()
#8 0x7ff14fb2a049 qt_message()
#9 0x7ff14fad590a QMessageLogger::fatal()
#10 0x7ff13cdc2133 GLXHelper::GLXHelper()
#11 0x7ff13cec8852 GLXHelper::instance()
#12 0x7ff13cf3e146 QtWebEngineCore::SurfaceFactoryQt::SupportsNativePixmaps()
#13 0x7ff13d0435ea ui::(anonymous namespace)::OzonePlatformQt::InitializeUI()
#14 0x7ff13de88aa0 ui::OzonePlatform::InitializeForUI()
#15 0x7ff14344be19 aura::Env::Init()
#16 0x7ff14344bf57 aura::Env::CreateInstance()
#17 0x7ff140071c12 content::BrowserMainLoop::InitializeToolkit()
#18 0x7ff140076371 content::BrowserMainRunnerImpl::Initialize()
#19 0x7ff13cf908c2 QtWebEngineCore::WebEngineContext::WebEngineContext()
#20 0x7ff13cf924cc QtWebEngineCore::WebEngineContext::current()
#21 0x7ff13cf10fa4 QtWebEngineCore::ProfileAdapter::ProfileAdapter()
#22 0x7ff141d1ca14 QWebEngineProfile::QWebEngineProfile()
#23 0x7ff14b1bcc79 sipQWebEngineProfile::sipQWebEngineProfile()
#24 0x7ff14b1bcdff init_type_QWebEngineProfile
#25 0x7ff150d91d16 sipSimpleWrapper_init
#26 0x7ff1513effb7 type_call
#27 0x7ff1514656d1 _PyObject_MakeTpCall.localalias
#28 0x7ff1515ffcaa _PyEval_EvalFrameDefault.localalias
#29 0x7ff1514658e8 _PyObject_FastCallDictTstate.localalias
#30 0x7ff151466405 slot_tp_init
#31 0x7ff1513effb7 type_call
#32 0x7ff1514656d1 _PyObject_MakeTpCall.localalias
#33 0x7ff1515ffcaa _PyEval_EvalFrameDefault.localalias
#34 0x7ff1514658e8 _PyObject_FastCallDictTstate.localalias
#35 0x7ff151466405 slot_tp_init
#36 0x7ff1513effb7 type_call
#37 0x7ff1514656d1 _PyObject_MakeTpCall.localalias
#38 0x7ff1515ffcaa _PyEval_EvalFrameDefault.localalias
#39 0x7ff1514658e8 _PyObject_FastCallDictTstate.localalias
#40 0x7ff151466405 slot_tp_init
#41 0x7ff1513effb7 type_call
#42 0x7ff1514656d1 _PyObject_MakeTpCall.localalias
#43 0x7ff1515ffcaa _PyEval_EvalFrameDefault.localalias
#44 0x7ff15160ab6d PyEval_EvalCode.localalias
#45 0x7ff15160ef20 run_eval_code_obj
#46 0x7ff15160f0f6 run_mod
#47 0x7ff15161909d _PyRun_SimpleFileObject.localalias
#48 0x7ff151619f11 _PyRun_AnyFileObject.localalias
#49 0x7ff1516208db Py_RunMain.localalias
#50 0x7ff150e2a47e __libc_start_call_main
#51 0x7ff150e2a539 __libc_start_main_alias_2
#52 0x000000401075 _start
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000246
 r12: 00007ffc61d30410 r13: 0000000000000006 r14: 00007ffc61d30850 r15: 0000000037266f20
  di: 0000000000005a11  si: 0000000000005a11  bp: 00007ff1519cc740  bx: 0000000000005a11
  dx: 0000000000000006  ax: 0000000000000000  cx: 00007ff150e99cdc  sp: 00007ffc61d302e0
  ip: 00007ff150e99cdc efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Aborted (core dumped)
```

### Additional context

The older issue (https://github.com/NixOS/nixpkgs/issues/409148) recommends using the beta drivers to fix this.

Zapzap starts with the beta drivers, however it does not show its GUI. This is the log output then:

```Argumento inválido ou ausente
XDG_SESSION_TYPE: wayland
INFO - Plataforma gráfica configurada: xcb
INFO - Escalonamento de tela configurado: 1.00
INFO - QTWEBENGINE_DICTIONARIES_PATH configurado: /usr/share/qt6/qtwebengine_dictionaries
Locale dir: /nix/store/yij4pwhmglxr2xk6cx14df26hl1l0w1b-zapzap-6.0.1.8/lib/python3.12/site-packages/zapzap/po
INFO - Configurações para QWebEngine: []
INFO - QT_SCALE_FACTOR_ROUNDING_POLICY configurado para RoundPreferFloor
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
libEGL warning: egl: failed to create dri2 screen
The following paths were searched for Qt WebEngine dictionaries:
  /usr/share/qt6/qtwebengine_dictionaries
but could not find it.
Spellchecking can not be enabled.

INFO - === Informações do QWebEngineProfile ===
INFO - Nome do perfil: storage-whats
INFO - Cache Path: /home/bodison/.cache/ZapZap/QtWebEngine/storage-whats
INFO - Http Cache Type: DiskHttpCache
INFO - Tamanho Máximo do Cache HTTP (Bytes): 0
INFO - Persistent Cookies Policy: AllowPersistentCookies
INFO - Path do Armazenamento Persistente: /home/bodison/.local/share/ZapZap/QtWebEngine/storage-whats
INFO - Path de Download: /home/bodison/Downloads
INFO - User Agent: Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.0.0 Safari/537.36
INFO - Spell Check Habilitado: False
INFO - Linguagens do Spell Check: ['en_CA']
INFO - =========================================
MESA: error: ZINK: failed to choose pdev
libEGL warning: egl: failed to create dri2 screen
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
notificationCounter:  True
Aplicando tema claro...
INFO - Proxy configurado: NoProxy (Desabilitado)
INFO - Proxy padrão habilitado: Sim
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QQuickWidget: Failed to get a QRhi from the top-level widget's window
QQuickWidget::resizeEvent() no QRhi
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QQuickWidget: Failed to get a QRhi from the top-level widget's window
QQuickWidget: Attempted to render scene with no rhi
[45321:7:0610/162257.602894:ERROR:command_buffer_proxy_impl.cc(131)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QQuickWidget: Failed to get a QRhi from the top-level widget's window
QQuickWidget::resizeEvent() no QRhi
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QQuickWidget: Failed to get a QRhi from the top-level widget's window
notificationCounter:  True
QQuickWidget: Attempted to render scene with no rhi
notificationCounter:  True
QQuickWidget: Attempted to render scene with no rhi
Aplicando tema claro...
notificationCounter:  True
notificationCounter:  True
notificationCounter:  True
notificationCounter:  True
```

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`

### Notify maintainers

@hatch01 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423107
