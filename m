From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password cli stuck on read
Date: Tue, 01 Jul 2025 19:03:50 +0000
Message-ID: <373415.c3025200866@nixpkgs.nixlore.dev>
In-Reply-To: <373415@nixpkgs.nixlore.dev>
References: <373415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373415#issuecomment-3025200866
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently tried a new version again (1password 8.10.82). It still fails. I looked into the logs when executing `op read ...`:

Trace of `1password --ozone-platform=wayland --log trace` on hyprland
```
INFO  2025-07-01T18:56:51.118+00:00 [1P] Extension connecting.
TRACE 2025-07-01T18:56:51.118+00:00 [1P] >blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmShowWarning(<NmCurrentStatusState>), client_info: NmClientInfo { pid: None, session: Browser }, cli_command_metadata: <Option < NmCliCommandMetadata >> }))
DEBUG 2025-07-01T18:56:51.118+00:00 [1P] Invoked: NativeMessaging { invocation: NmShowWarning(<NmCurrentStatusState>), client_info: NmClientInfo { pid: None, session: Browser }, cli_command_metadata: <Option < NmCliCommandMetadata >> }
TRACE 2025-07-01T18:56:51.118+00:00 [1P] <blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmShowWarning(<NmCurrentStatusState>), client_info: NmClientInfo { pid: None, session: Browser }, cli_command_metadata: <Option < NmCliCommandMetadata >> })) (0.000s)
TRACE 2025-07-01T18:56:51.120+00:00 [1P] updated client info
TRACE 2025-07-01T18:56:51.120+00:00 [1P] >blocking event loop invoke Invocation(External(LockState(<Option < AccountUuid >>)))
DEBUG 2025-07-01T18:56:51.120+00:00 [1P] Invoked: LockState(<Option < AccountUuid >>)
TRACE 2025-07-01T18:56:51.120+00:00 [1P] <blocking event loop invoke Invocation(External(LockState(<Option < AccountUuid >>))) (0.000s)
TRACE 2025-07-01T18:56:51.121+00:00 [1P] >blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> }))
DEBUG 2025-07-01T18:56:51.121+00:00 [1P] Invoked: NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> }
TRACE 2025-07-01T18:56:51.121+00:00 [1P] <blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> })) (0.000s)
TRACE 2025-07-01T18:56:51.123+00:00 [1P] updated client info
TRACE 2025-07-01T18:56:51.123+00:00 [1P] >blocking event loop invoke Invocation(External(LockState(<Option < AccountUuid >>)))
DEBUG 2025-07-01T18:56:51.123+00:00 [1P] Invoked: LockState(<Option < AccountUuid >>)
TRACE 2025-07-01T18:56:51.123+00:00 [1P] <blocking event loop invoke Invocation(External(LockState(<Option < AccountUuid >>))) (0.000s)
TRACE 2025-07-01T18:56:51.123+00:00 [1P] >blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> }))
DEBUG 2025-07-01T18:56:51.123+00:00 [1P] Invoked: NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> }
TRACE 2025-07-01T18:56:51.123+00:00 [1P] <blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> })) (0.000s)
TRACE 2025-07-01T18:56:51.126+00:00 [1P] updated client info
TRACE 2025-07-01T18:56:51.126+00:00 [1P] >blocking event loop invoke Invocation(External(LockState(<Option < AccountUuid >>)))
DEBUG 2025-07-01T18:56:51.126+00:00 [1P] Invoked: LockState(<Option < AccountUuid >>)
TRACE 2025-07-01T18:56:51.126+00:00 [1P] <blocking event loop invoke Invocation(External(LockState(<Option < AccountUuid >>))) (0.000s)
TRACE 2025-07-01T18:56:51.126+00:00 [1P] >blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> }))
DEBUG 2025-07-01T18:56:51.126+00:00 [1P] Invoked: NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> }
TRACE 2025-07-01T18:56:51.126+00:00 [1P] <blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmRequestAccounts(<NmRequestAccountsRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> })) (0.000s)
TRACE 2025-07-01T18:56:51.129+00:00 [1P] updated client info
TRACE 2025-07-01T18:56:51.129+00:00 [1P] >blocking event loop invoke Invocation(External(LockState(<Option < AccountUuid >>)))
DEBUG 2025-07-01T18:56:51.129+00:00 [1P] Invoked: LockState(<Option < AccountUuid >>)
TRACE 2025-07-01T18:56:51.129+00:00 [1P] <blocking event loop invoke Invocation(External(LockState(<Option < AccountUuid >>))) (0.000s)
TRACE 2025-07-01T18:56:51.129+00:00 [1P] >blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmRequestAuthorization(<NmRequestAuthorizationRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> }))
DEBUG 2025-07-01T18:56:51.129+00:00 [1P] Invoked: NativeMessaging { invocation: NmRequestAuthorization(<NmRequestAuthorizationRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> }
TRACE 2025-07-01T18:56:51.129+00:00 [1P] <blocking event loop invoke Invocation(External(NativeMessaging { invocation: NmRequestAuthorization(<NmRequestAuthorizationRequest>), client_info: NmClientInfo { pid: Some(1187164), session: Cli(Tty { session_id: 1181057, session_start_time: <U53> }) }, cli_command_metadata: <Option < NmCliCommandMetadata >> })) (0.000s)
DEBUG 2025-07-01T18:56:51.131+00:00 [1P] failed to connect to swaywm
TRACE 2025-07-01T18:56:51.132+00:00 [1P] /builds/dev/core/core/foundation/op-system-auth/src/lib.rs:305 Is expired check SkUnlock
INFO  2025-07-01T18:56:51.132+00:00 [1P] Biometry is available for 1 or more accounts
```
Note that it says `failed to connect to swaywm`, even though I'm on Hyprland. Apparently 1password has special support for sway and doesn't detect this correctly. Also note that this all did work on 8.10.40, but now on 8.10.44 - 8.10.82 it broke.

I did find a workaround. `op` does work when running 1password using `1password --ozone-platform-hint=x11`. There it does pop up the authentication window.

Apparently this is a known issue: https://www.1password.community/discussions/developers/1password-fails-to-prompt-for-approval-when-using-hyprland/147361
