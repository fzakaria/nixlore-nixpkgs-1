From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: insync first start GUI can't open web browser to setup account, no icon on panel
Date: Sun, 29 Oct 2023 08:25:19 +0000
Message-ID: <264124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264124
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to run first time insync I get a blank/empty icon on the panel but the app/widget runs on the panel. The insync window opens on the desktop but when clicking to setup any account it will try to open the web browser but fails without any error on screen.

OS: NixOS 23.11 (unstable)
KDE Plasma Version: 5.27.8
KDE Frameworks Version: 5.110.0
Qt Version: 5.15.10
Windows system: Wayland
NixOS Package: [insync](https://search.nixos.org/packages?channel=unstable&show=insync&from=0&size=50&sort=relevance&type=packages&query=insync) installed via nixos/configuration.nix
Default Web browser: Google Chrome

### Steps To Reproduce
Steps to reproduce the behavior:
1. Logon to KDE/Plasma Wayland desktop;
2. insync will start automatically, widget on panel and window open on desktop;
3. Or, run "insync start" via Krunner or the terminal;
4. First time configuration window for insync will open;
5. insync systraywidget on panel works with a blank icon (known issue);
6. Try to click any of "Add Google Drive", "Add OneDrive" or "Add Dropbox" accounts to configure:
7. A warning from KIO Client window will appear with "This will start the program: Google Chrome", click "Continue" to proceed;
8. Nothing happens;

### Expected behavior
Progression on the configuration of new accounts on insync, authentication sign-in via web browser

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/56384317/dc95bde4-cf96-488a-8658-96b429147fde)

### Additional context
Trying to run on terminal we get the following errors:
```$ insync start --no-daemon
Unsetting QT_STYLE_OVERRIDE=
Unsetting QT_QPA_PLATFORMTHEME=
XKB_CONFIG_ROOT=/nix/store/096yg7fc67py86w0bm6g7a32npgyh5ic-xkeyboard-config-2.39/share/X11/xkb/
Using Wayland-EGL
xkbcommon: ERROR: couldn't find a Compose file for locale "en_GB.UTF-8" (mapped to "en_GB.UTF-8")
QSystemTrayIcon::setVisible: No Icon set
INFO     2023-10-29 07:42:43,888 [mainlogs:_log_run:138] Core(app_version=3.8.6.50504, platform=Linux-x86_64-nixos/23.11) initialized
INFO     2023-10-29 07:42:43,906 [mainsettings:_load_settings:236] Loaded settings, machine fingerprint = KM9Z9KIhCeUEneLd-8lp-G2IUIg=
Using the 'xdg-shell' shell integration
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
INFO     2023-10-29 07:42:44,013 [app:start_core:65] core started
INFO     2023-10-29 07:42:44,015 [unix_socket_server:start:106] unix socket server thread start
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 12000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 12000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 12000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 12000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 24000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 48000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.slides"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.dropbox.paper"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.dropbox.papert"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.dropbox.gsheet"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.map"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.form"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.doc"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.script"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.note"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.dropbox.gslides"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.dropbox.gdoc"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.draw"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.dropbox.web"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.table"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.link"
kf.service.sycoca: Service type not found: "application/vnd.insync.link.drive.sheet"
kf.config.core: Access to ' "/run/current-system/sw/share/applications/google-chrome.desktop" ' denied, not owned by root and executable flag not set.
kf.kio.core: Unable to open replacement file for "/run/current-system/sw/share/applications/google-chrome.desktop" "Existing file /run/current-system/sw/share/applications/google-chrome.desktop is not writable"
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 12000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 24000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 96000
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 96000
INFO     2023-10-29 07:44:18,422 [app:quit:80] quitting
INFO     2023-10-29 07:44:18,423 [unix_socket_server:stop:126] unix socket server thread stop
ERROR    2023-10-29 07:44:18,433 [workbase:__run:257] While running ExternalLogin(cloud='gd')
Traceback (most recent call last):
  File "idesksync/workbase.py", line 246, in __run
  File "ideskcore/loginwork.py", line 77, in _do
  File "ideskcore/loginwork.py", line 152, in read_line
  File "idesknet/httpclient.py", line 608, in read
  File "idesknet/httpclient.py", line 589, in read1
idesknet.httpclient.HTTPClosedError
ERROR    2023-10-29 07:44:18,434 [workbase:_log_task_exception:449] While running ExternalLogin(cloud='gd')
Traceback (most recent call last):
  File "idesksync/workbase.py", line 246, in __run
  File "ideskcore/loginwork.py", line 77, in _do
  File "ideskcore/loginwork.py", line 152, in read_line
  File "idesknet/httpclient.py", line 608, in read
  File "idesknet/httpclient.py", line 589, in read1
idesknet.httpclient.HTTPClosedError
ERROR    2023-10-29 07:44:18,435 [uidata:__await_and_return_result:163] Unexpected error while calling 'add_account'
Traceback (most recent call last):
  File "ideskui/uidata.py", line 155, in __await_and_return_result
  File "ideskui/appui.py", line 125, in add_account
  File "ideskapi/apibase.py", line 73, in __call__
  File "ideskcore/mainsync.py", line 297, in setup_account
  File "ideskcore/mainsync.py", line 146, in external_login
  File "idesksync/workbase.py", line 246, in __run
  File "ideskcore/loginwork.py", line 77, in _do
  File "ideskcore/loginwork.py", line 152, in read_line
  File "idesknet/httpclient.py", line 608, in read
  File "idesknet/httpclient.py", line 589, in read1
idesknet.httpclient.HTTPClosedError
js: Uncaught (in promise) #<Object>
INFO     2023-10-29 07:44:18,439 [app:stop:75] core stopped
INFO     2023-10-29 07:44:18,440 [app:stop:77] clean exit
```
### Notify maintainers
@hellwolf

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11pre537656.7c9cc5a6e5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264124
