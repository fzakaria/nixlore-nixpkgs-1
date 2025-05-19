From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_follow_0.3.7_=E2=86=92_0.6.3?=
Date: Mon, 19 May 2025 06:29:27 +0000
Message-ID: <408263.c2889773824@nixpkgs.nixlore.dev>
In-Reply-To: <408263@nixpkgs.nixlore.dev>
References: <408263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408263#issuecomment-2889773824
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@f1shjwj](https://github.com/f1shjwj) Opened a PR: [#408358](https://github.com/NixOS/nixpkgs/pull/408358). The app seems to open, but I don't have an account to test out the functionality. Would you be willing to build it yourself and test if everything works as expected, please?

Thank you for the PR! As a NixOS beginner, I've tried my best to test it:

My system environment:
- NixOS: 24.11
- Niri: 25.02
- Nixpkgs: 24.11

What I did:
```bash
git clone https://github.com/NixOS/nixpkgs.git --depth 1
cd nixpkgs
git fetch origin pull/408358/head:pr-408358 --depth 1
git checkout pr-408358
nix-shell -I nixpkgs=. -p folo
follow
```

Test results:
- The icon successfully appeared in my Waybar
- Right-clicking the icon brings up a context menu
- However, none of the menu options respond when selected
- Command line output logs: 
```
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
[main] device id: e8f6372073f43276a060f255847683f6836d654c422c029f335ac35c590d7fd0
constructor {
  debug: true,
  firebase: {
    apiKey: 'AIzaSyDuM93019tp8VI7wsszJv8ChOs7b1EE5Hk',
    appId: '1:194977404578:web:1920bb0c9ea5e2373669fb',
    authDomain: 'follow-428106.firebaseapp.com',
    measurementId: 'G-SJE57D4F14',
    messagingSenderId: '194977404578',
    projectId: 'follow-428106',
    storageBucket: 'follow-428106.appspot.com'
  },
  persistentIds: [],
  credentials: undefined,
  bundleId: 'is.follow',
  chromeId: 'is.follow'
}
12:50:48.574 (main)        › PushReceiver initialized with credentials undefined and firebase config {"apiKey":"AIzaSyDuM93019tp8VI7wsszJv8ChOs7b1EE5Hk","appId":"1:194977404578:web:1920bb0c9ea5e2373669fb","authDomain":"follow-428106.firebaseapp.com","measurementId":"G-SJE57D4F14","messagingSenderId":"194977404578","projectId":"follow-428106","storageBucket":"follow-428106.appspot.com"}
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
12:50:49.074 (main)        › load dynamic render entry null
12:50:49.093 (main)        › load URL app://follow.is/nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/renderer/index.html
12:50:49.095 (main)        › auto-updater feed config {
  channel: 'stable',
  provider: 'custom',
  repo: 'follow',
  owner: 'RSSNext',
  releaseType: 'release'
}
(node:39432) UnhandledPromiseRejectionWarning: Error: Sentry SDK should be initialized before the Electron app 'ready' event is fired
    at configureProtocol (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index-DGblrXzN.js:18152:11)
    at configureIPC (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index-DGblrXzN.js:18209:5)
    at init (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index-DGblrXzN.js:18353:3)
    at initializeSentry (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index.js:69468:3)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:39432) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
12:50:50.208               › Folo: Follow everything in one place https://github.com/RSSNext/Folo
12:50:50.217               › Initialize Folo...
12:50:50.239               › migration took 19ms
12:50:50.239               › hydrateSettings took 19ms
12:50:50.241               › setting sync took 20ms
12:50:50.242               › i18n took 15ms
12:50:50.317               › hydrateDatabaseToStore took 73ms
12:50:50.319               › initAnalytics took 1ms
12:50:50.319               › Initialize Folo done, 101ms
12:50:50.647               › App is ready 1570ms
[39432:0519/125050.658697:ERROR:exported_object.cc(48)] org.kde.StatusNotifierItem.Activate is already exported
[39432:0519/125050.658729:ERROR:exported_object.cc(48)] org.kde.StatusNotifierItem.ContextMenu is already exported
[39432:0519/125050.658739:ERROR:exported_object.cc(48)] org.kde.StatusNotifierItem.Scroll is already exported
[39432:0519/125050.658747:ERROR:exported_object.cc(48)] org.kde.StatusNotifierItem.SecondaryActivate is already exported
[39432:0519/125050.658757:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.AboutToShow is already exported
[39432:0519/125050.658765:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.AboutToShowGroup is already exported
[39432:0519/125050.658774:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.Event is already exported
[39432:0519/125050.658782:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.EventGroup is already exported
[39432:0519/125050.658791:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.GetGroupProperties is already exported
[39432:0519/125050.658798:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.GetLayout is already exported
[39432:0519/125050.658808:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.GetProperty is already exported
[39432:0519/125050.658843:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.GetAll is already exported
[39432:0519/125050.658861:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.Get is already exported
[39432:0519/125050.658871:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.Set is already exported
[39432:0519/125050.658879:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.GetAll is already exported
[39432:0519/125050.658887:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.Get is already exported
[39432:0519/125050.658896:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.Set is already exported
[39432:0519/125050.720508:ERROR:browser_main_loop.cc(276)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
12:50:50.839               › dayjs loaded:  zh-cn
Request failed with network error. Wait 10s and retry
12:50:59.465 (main)        › Error checking for updates TypeError: fetch failed
    at node:internal/deps/undici/undici:13502:13
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
    at async getLatestReleaseTag (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index.js:62578:15)
    at async getFileDownloadUrl (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index.js:62583:15)
    at async getLatestReleaseManifest (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index.js:62587:16)
    at async canUpdateRender (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index.js:62607:20)
    at async upgradeRenderIfNeeded (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index.js:64098:29)
    at async checkForAppUpdates (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index.js:64115:32)
Request failed with network error. Wait 10s and retry
Request failed with network error. Wait 10s and retry
Request failed with network error. Wait 10s and retry
^C12:52:06.339 (main)        › App is quitting
```
