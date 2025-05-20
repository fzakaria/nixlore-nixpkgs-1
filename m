From: "Vazgen005" <Vazgen005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zapzap: ZapZap crashes on start
Date: Tue, 20 May 2025 18:38:01 +0000
Message-ID: <409148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409148
X-GitHub-Login: Vazgen005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

ZapZap crashes on start.

### Steps to reproduce

```bash
nix-shell -p zapzap
zapzap
```

### Expected behaviour

ZapZap runs

### Screenshots

_No response_

### Relevant log output

```console
[vaz005@vaz-nixos:~]$ nix-shell -p zapzap
these 7 paths will be fetched (4.47 MiB download, 33.15 MiB unpacked):
  /nix/store/xmvaxz2b0bjm3jk5hjmqpa1xcchdvb1m-python3.12-dbus-python-1.4.0-dev
  /nix/store/n0jirycz9v320fsf0124bsd9xsbjn5x5-python3.12-pyqt6-6.9.0
  /nix/store/kki8k5lvqyjslbyf60591s95hglm4bnr-python3.12-pyqt6-6.9.0-dev
  /nix/store/13vr1xvxw6mzh47d5bpd64l1nxs8fiik-python3.12-pyqt6-sip-13.8.0
  /nix/store/qxd8vqh170xadx1yhmlv840y6mqfkr49-python3.12-pyqt6-webengine-6.8.0
  /nix/store/8ganfwgkbcfz4l5rh23gh2i6ph4jcv17-python3.12-pyqt6-webengine-6.8.0-dev
  /nix/store/yij4pwhmglxr2xk6cx14df26hl1l0w1b-zapzap-6.0.1.8
copying path '/nix/store/xmvaxz2b0bjm3jk5hjmqpa1xcchdvb1m-python3.12-dbus-python-1.4.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n0jirycz9v320fsf0124bsd9xsbjn5x5-python3.12-pyqt6-6.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/13vr1xvxw6mzh47d5bpd64l1nxs8fiik-python3.12-pyqt6-sip-13.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qxd8vqh170xadx1yhmlv840y6mqfkr49-python3.12-pyqt6-webengine-6.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kki8k5lvqyjslbyf60591s95hglm4bnr-python3.12-pyqt6-6.9.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8ganfwgkbcfz4l5rh23gh2i6ph4jcv17-python3.12-pyqt6-webengine-6.8.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yij4pwhmglxr2xk6cx14df26hl1l0w1b-zapzap-6.0.1.8' from 'https://cache.nixos.org'...

[nix-shell:~]$ zapzap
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
#0 0x7f35d4a52f05 base::debug::CollectStackTrace()
#1 0x7f35d4a36546 base::debug::StackTrace::StackTrace()
#2 0x7f35d4a536f9 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7f35e3841470 (/nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6+0x4146f)
#4 0x7f35e3899cdc __pthread_kill_implementation
#5 0x7f35e38413c6 __GI_raise
#6 0x7f35e382893a __GI_abort
#7 0x7f35e26d431f qAbort()
#8 0x7f35e272a049 qt_message()
#9 0x7f35e26d590a QMessageLogger::fatal()
#10 0x7f35cf9c2133 GLXHelper::GLXHelper()
#11 0x7f35cfac8852 GLXHelper::instance()
#12 0x7f35cfb3e146 QtWebEngineCore::SurfaceFactoryQt::SupportsNativePixmaps()
#13 0x7f35cfc435ea ui::(anonymous namespace)::OzonePlatformQt::InitializeUI()
#14 0x7f35d0a88aa0 ui::OzonePlatform::InitializeForUI()
#15 0x7f35d604be19 aura::Env::Init()
#16 0x7f35d604bf57 aura::Env::CreateInstance()
#17 0x7f35d2c71c12 content::BrowserMainLoop::InitializeToolkit()
#18 0x7f35d2c76371 content::BrowserMainRunnerImpl::Initialize()
#19 0x7f35cfb908c2 QtWebEngineCore::WebEngineContext::WebEngineContext()
#20 0x7f35cfb924cc QtWebEngineCore::WebEngineContext::current()
#21 0x7f35cfb10fa4 QtWebEngineCore::ProfileAdapter::ProfileAdapter()
#22 0x7f35d491ca14 QWebEngineProfile::QWebEngineProfile()
#23 0x7f35de414c79 sipQWebEngineProfile::sipQWebEngineProfile()
#24 0x7f35de414dff init_type_QWebEngineProfile
#25 0x7f35e3a2cd16 sipSimpleWrapper_init
#26 0x7f35e3deffb7 type_call
#27 0x7f35e3e656d1 _PyObject_MakeTpCall.localalias
#28 0x7f35e3fffcaa _PyEval_EvalFrameDefault.localalias
#29 0x7f35e3e658e8 _PyObject_FastCallDictTstate.localalias
#30 0x7f35e3e66405 slot_tp_init
#31 0x7f35e3deffb7 type_call
#32 0x7f35e3e656d1 _PyObject_MakeTpCall.localalias
#33 0x7f35e3fffcaa _PyEval_EvalFrameDefault.localalias
#34 0x7f35e3e658e8 _PyObject_FastCallDictTstate.localalias
#35 0x7f35e3e66405 slot_tp_init
#36 0x7f35e3deffb7 type_call
#37 0x7f35e3e656d1 _PyObject_MakeTpCall.localalias
#38 0x7f35e3fffcaa _PyEval_EvalFrameDefault.localalias
#39 0x7f35e3e658e8 _PyObject_FastCallDictTstate.localalias
#40 0x7f35e3e66405 slot_tp_init
#41 0x7f35e3deffb7 type_call
#42 0x7f35e3e656d1 _PyObject_MakeTpCall.localalias
#43 0x7f35e3fffcaa _PyEval_EvalFrameDefault.localalias
#44 0x7f35e400ab6d PyEval_EvalCode.localalias
#45 0x7f35e400ef20 run_eval_code_obj
#46 0x7f35e400f0f6 run_mod
#47 0x7f35e401909d _PyRun_SimpleFileObject.localalias
#48 0x7f35e4019f11 _PyRun_AnyFileObject.localalias
#49 0x7f35e40208db Py_RunMain.localalias
#50 0x7f35e382a47e __libc_start_call_main
#51 0x7f35e382a539 __libc_start_main_alias_2
#52 0x000000401075 _start
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000008 r11: 0000000000000246
 r12: 00007ffc16c32e80 r13: 0000000000000006 r14: 00007ffc16c332c0 r15: 000000002be5b670
  di: 000000000000589d  si: 000000000000589d  bp: 00007f35e4412740  bx: 000000000000589d
  dx: 0000000000000006  ax: 0000000000000000  cx: 00007f35e3899cdc  sp: 00007ffc16c32d50
  ip: 00007f35e3899cdc efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Aborted (core dumped)
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.11 (Xantusia), 25.11pre802366.292fa7d4f651`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixos-stable-24.11"`
 - nixpkgs: `/nix/store/vxgvkqagqdy0nr1dgsl8zr10c2j27g66-nixos/nixos`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409148
