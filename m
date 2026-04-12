From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lomiri.lomiri*: Init online accounts manager & settings plugin
Date: Sun, 12 Apr 2026 12:12:52 +0000
Message-ID: <340391.c4231479672@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391#issuecomment-4231479672
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lomiri Notes App added, as an application that adds its own SSO provider data. Entries now show up in the Accounts section of LSS. Clicking on one opens a new window from LOA:
```
dbus-daemon[1304]: [session uid=1000 pid=1304 pidfd=5] Activating service name='com.lomiri.OnlineAccountsUi' requested by ':1.55' (uid=1000 pid=1718 comm="/nix/store/vdwmpl0qag53xrja8hyc9x1vq3cswgjg-lomiri")
dbus-daemon[1304]: [session uid=1000 pid=1304 pidfd=5] Successfully activated service 'com.lomiri.OnlineAccountsUi'
com.lomiri.OnlineAccountsUi[1742]: App ID: "unconfined"
com.lomiri.OnlineAccountsUi[1747]: libEGL warning: failed to get driver name for fd -1
com.lomiri.OnlineAccountsUi[1747]: libEGL warning: MESA-LOADER: failed to retrieve device information
com.lomiri.OnlineAccountsUi[1747]: libEGL warning: failed to get driver name for fd -1
com.lomiri.OnlineAccountsUi[1747]: MESA: error: ZINK: failed to choose pdev
com.lomiri.OnlineAccountsUi[1747]: libEGL warning: egl: failed to create dri2 screen
com.lomiri.OnlineAccountsUi[1747]: virtual void OnlineAccountsPlugin::Plugin::registerTypes(const char*) Lomiri.OnlineAccounts.Plugin
com.lomiri.OnlineAccountsUi[1747]: file:///nix/store/ikik0ljpfnpfvhrvs7swaac6xlxri8rp-lomiri-online-accounts-0.20/share/lomiri-online-accounts/qml-plugins/notes.ubports_evernote-account-plugin/Main.qml:25:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
com.lomiri.OnlineAccountsUi[1747]: file:///nix/store/mqbs5myrpvadgddnvj3rkx9cmdf59smj-lomiri-online-accounts-unwrapped-0.20/lib/qt-5.15.18/qml/Lomiri/OnlineAccounts/Plugin/KeyboardRectangle.qml:55:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
com.lomiri.OnlineAccountsUi[1747]: qml: Authenticating...
dbus-daemon[1304]: [session uid=1000 pid=1304 pidfd=5] Activating service name='com.google.code.AccountsSSO.SingleSignOn' requested by ':1.60' (uid=1000 pid=1747 comm="/nix/store/mqbs5myrpvadgddnvj3rkx9cmdf59smj-lomiri")
com.lomiri.OnlineAccountsUi[1747]: file:///nix/store/mqbs5myrpvadgddnvj3rkx9cmdf59smj-lomiri-online-accounts-unwrapped-0.20/lib/qt-5.15.18/qml/Lomiri/OnlineAccounts/Plugin/OAuthMain.qml:43:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
com.lomiri.OnlineAccountsUi[1747]: QWindow::fromWinId(): platform plugin does not support foreign windows.
dbus-daemon[1304]: [session uid=1000 pid=1304 pidfd=5] Successfully activated service 'com.google.code.AccountsSSO.SingleSignOn'
com.lomiri.OnlineAccountsUi[1747]: qml: Credentials stored, id: 1
com.lomiri.OnlineAccountsUi[1747]: qml: Authentication error, code 1
com.lomiri.OnlineAccountsUi[1747]: qml: Removing credentials...
com.lomiri.OnlineAccountsUi[1747]: qml: ====== PLUGIN FINISHED ======
com.lomiri.OnlineAccountsUi[1742]: QProcess: Destroyed while process ("/nix/store/mqbs5myrpvadgddnvj3rkx9cmdf59smj-lomiri-online-accounts-unwrapped-0.20/bin/lomiri-online-accounts-ui") is still running.
lomiri-system-settings[1718]: RequestAccess failed: QDBusError("com.lomiri.OnlineAccountsUi.UserCanceled", "Canceled")
```
https://gitlab.com/ubports/development/core/lomiri-online-accounts/-/blob/8275ff5eb3b891b2214e0c62623631748500feea/online-accounts-plugins/lib/module/qml5/OAuth.qml#L289
https://gitlab.com/accounts-sso/accounts-qml-module/-/blob/05e79ebbbf3784a87f72b7be571070125c10dfe3/src/account-service.cpp#L444
