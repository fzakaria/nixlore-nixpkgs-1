From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_follow_0.3.7_=E2=86=92_0.6.3?=
Date: Sun, 25 May 2025 04:01:20 +0000
Message-ID: <408263.c2907593444@nixpkgs.nixlore.dev>
In-Reply-To: <408263@nixpkgs.nixlore.dev>
References: <408263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408263#issuecomment-2907593444
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amadejkastelic 

Apologies for the delayed response. Here are my findings:

On NixOS 24.11 + Niri 25.02: I followed your instructions, but the behavior remains unchanged:
- The application window fails to open
- Right-click menu options on the Waybar icon remain unresponsive

On NixOS 25.05 + Niri 25.05: After updating both NixOS and Niri:
- The application launches normally
- After logging in, most functionalities seem to work as expected
- However, the right-click menu options on the Waybar icon still show no response

```
f1shjwj@F1shjwj-Code01 ~/C/nixpkgs (pr-408358)> nix-shell -I nixpkgs=. -p folo

[nix-shell:~/Codespace/nixpkgs]$ follow 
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
  credentials: {
    keys: {
      privateKey: '6Aua_nQvp0TnoHA5AWdQEgOeQk96cJ7_hMRujCyanfE',
      publicKey: 'BPsGpAeMBZCLU3spH_XkTktvymw2uMZTieT_frRmypggPF2r8GoXQF81w5Q38oefY8Y8UA1-OeN2AaikbTHzojU',
      authSecret: 'WpL20-IUUPn8f1_mPtg2_g'
    },
    gcm: {
      token: 'dsCzRiWyP8E:APA91bGpkm0MKEAwDrOGxPoSWbqVzNrDl31MAiLI8gRhujNW1WqMdv9ZnILTJVB3tccSgGR5zDSg5kZL8Uo1v6dqqOEJ6G4gS7KXUZzQKxq9hvE8TJ0bAzsAIwZZBijszciRdES01Eib',
      androidId: '5171002110110993060',
      securityToken: '7661546916106126563',
      appId: 'wp:is.follow#3abd02fa-92e1-4456-8bee-9a7c079fb59f'
    },
    fcm: {
      token: 'cmJQIzxbf98231tdBIfi1F:APA91bGUHRZ9_jMg4bFSK2-2C9eYXqS2jeRlVhL2xykF8H2KElZz009fHNhMa3xIXTqn-vZXHn4DwHf3QtYZvmU393bezVGTvWI40Cipz87rK7zn8UH6np4',
      installation: [Object]
    },
    config: { bundleId: 'is.follow', projectId: 'follow-428106', vapidKey: '' }
  },
  bundleId: 'is.follow',
  chromeId: 'is.follow'
}
11:49:34.167 (main)        › PushReceiver initialized with credentials {"keys":{"privateKey":"6Aua_nQvp0TnoHA5AWdQEgOeQk96cJ7_hMRujCyanfE","publicKey":"BPsGpAeMBZCLU3spH_XkTktvymw2uMZTieT_frRmypggPF2r8GoXQF81w5Q38oefY8Y8UA1-OeN2AaikbTHzojU","authSecret":"WpL20-IUUPn8f1_mPtg2_g"},"gcm":{"token":"dsCzRiWyP8E:APA91bGpkm0MKEAwDrOGxPoSWbqVzNrDl31MAiLI8gRhujNW1WqMdv9ZnILTJVB3tccSgGR5zDSg5kZL8Uo1v6dqqOEJ6G4gS7KXUZzQKxq9hvE8TJ0bAzsAIwZZBijszciRdES01Eib","androidId":"5171002110110993060","securityToken":"7661546916106126563","appId":"wp:is.follow#3abd02fa-92e1-4456-8bee-9a7c079fb59f"},"fcm":{"token":"cmJQIzxbf98231tdBIfi1F:APA91bGUHRZ9_jMg4bFSK2-2C9eYXqS2jeRlVhL2xykF8H2KElZz009fHNhMa3xIXTqn-vZXHn4DwHf3QtYZvmU393bezVGTvWI40Cipz87rK7zn8UH6np4","installation":{"token":"eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCJ9.eyJhcHBJZCI6IjE6MTk0OTc3NDA0NTc4OndlYjoxOTIwYmIwYzllYTVlMjM3MzY2OWZiIiwiZXhwIjoxNzQ4NzQ5NjQ0LCJmaWQiOiJjbUpRSXp4YmY5ODIzMXRkQklmaTFGIiwicHJvamVjdE51bWJlciI6MTk0OTc3NDA0NTc4fQ.AB2LPV8wRQIhAKoYSnvX47hKEeL83UQa1Q2QhEaE8TaFCJtiBRUXsNdhAiAcNUmXH7yrPrbqZ10RJ7r3uuRn7G0NaQ-N646ejpiVYg","createdAt":1748144844224,"expiresIn":604800000,"refreshToken":"3_AS3qfwJ6r4vaxfQGFKmd9AsxVxP_HAfRWosg6BJu0q0qIECtvIkYi57f5nB6CxAKptAmRnEOHzQLIG0XGjomr_JZiZp_W_YfoBWSPThBUMoyNg","fid":"cmJQIzxbf98231tdBIfi1F"}},"config":{"bundleId":"is.follow","projectId":"follow-428106","vapidKey":""}} and firebase config {"apiKey":"AIzaSyDuM93019tp8VI7wsszJv8ChOs7b1EE5Hk","appId":"1:194977404578:web:1920bb0c9ea5e2373669fb","authDomain":"follow-428106.firebaseapp.com","measurementId":"G-SJE57D4F14","messagingSenderId":"194977404578","projectId":"follow-428106","storageBucket":"follow-428106.appspot.com"}
11:49:34.309 (main)        › load dynamic render entry /home/f1shjwj/.config/Folo/render/0.4.7/index.html
11:49:34.315 (main)        › load URL app://follow.is/home/f1shjwj/.config/Folo/render/0.4.7/index.html
11:49:34.316 (main)        › Loading proxy: http://127.0.0.1:7897,direct://
11:49:34.317 (main)        › auto-updater feed config {
  channel: 'stable',
  provider: 'custom',
  repo: 'follow',
  owner: 'RSSNext',
  releaseType: 'release'
}
(node:94334) UnhandledPromiseRejectionWarning: Error: Sentry SDK should be initialized before the Electron app 'ready' event is fired
    at configureProtocol (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index-DGblrXzN.js:18152:11)
    at configureIPC (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index-DGblrXzN.js:18209:5)
    at init (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index-DGblrXzN.js:18353:3)
    at initializeSentry (file:///nix/store/nka3lk92cyrx8vqa5n6rxyzsa9vsdrrk-folo-0.4.6/share/follow/apps/desktop/dist/main/index.js:69468:3)
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:94334) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
11:49:34.701               › Folo: Follow everything in one place https://github.com/RSSNext/Folo
11:49:34.702               › Initialize Folo...
11:49:34.708               › migration took 5ms
11:49:34.709               › hydrateSettings took 6ms
11:49:34.709               › setting sync took 6ms
11:49:34.710               › i18n took 5ms
11:49:34.799               › hydrateDatabaseToStore took 88ms
11:49:34.800               › initAnalytics took 1ms
11:49:34.800               › Initialize Folo done, 98ms
11:49:34.921 (hot-updater) › Fetching manifest from https://github.com/RSSNext/follow/releases/download/v0.4.8/manifest.yml
[94334:0525/114934.946178:ERROR:exported_object.cc(48)] org.kde.StatusNotifierItem.Activate is already exported
[94334:0525/114934.946203:ERROR:exported_object.cc(48)] org.kde.StatusNotifierItem.ContextMenu is already exported
[94334:0525/114934.946211:ERROR:exported_object.cc(48)] org.kde.StatusNotifierItem.Scroll is already exported
[94334:0525/114934.946218:ERROR:exported_object.cc(48)] org.kde.StatusNotifierItem.SecondaryActivate is already exported
[94334:0525/114934.946229:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.AboutToShow is already exported
[94334:0525/114934.946237:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.AboutToShowGroup is already exported
[94334:0525/114934.946242:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.Event is already exported
[94334:0525/114934.946246:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.EventGroup is already exported
[94334:0525/114934.946251:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.GetGroupProperties is already exported
[94334:0525/114934.946272:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.GetLayout is already exported
[94334:0525/114934.946278:ERROR:exported_object.cc(48)] com.canonical.dbusmenu.GetProperty is already exported
[94334:0525/114934.946281:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.GetAll is already exported
[94334:0525/114934.946317:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.Get is already exported
[94334:0525/114934.946321:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.Set is already exported
[94334:0525/114934.946334:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.GetAll is already exported
[94334:0525/114934.946338:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.Get is already exported
[94334:0525/114934.946342:ERROR:exported_object.cc(48)] org.freedesktop.DBus.Properties.Set is already exported
11:49:34.944               › App is ready 634ms
[94334:0525/114934.967744:ERROR:browser_main_loop.cc(276)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
11:49:35.163               › dayjs loaded:  zh-cn
```
