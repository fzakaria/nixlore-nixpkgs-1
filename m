From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Tue, 12 Nov 2024 23:01:36 +0000
Message-ID: <316975.c2471788558@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2471788558
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 I gave it a try and uh.... it immediately crashes with my system 😅 . It tries to connect to WiVRn but then immediately disconnects and spams this in the terminal (completely floods it actually!):
```
ERROR [ipc_send] sendmsg(136) failed: '32' 'Broken pipe'!
ERROR [ipc_client_session_poll_events] ipc_call_session_poll_events failed: XRT_ERROR_IPC_FAILURE [/nix/store/BFF96Z4FKNP9SY4RK6JN084IPWD8QYK4-source-patched/src/xrt/ipc/client/ipc_client_session.c:56]
XR_ERROR_INSTANCE_LOST in xrPollEvent: Call to "xrt_session_poll_events" failed
XR_ERROR_SESSION_LOST in xrSyncActions: Session is lost
XR_ERROR_SESSION_LOST in xrLocateSpace: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStatePose: Session is lost
XR_ERROR_SESSION_LOST in xrLocateSpace: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStatePose: Session is lost
XR_ERROR_SESSION_LOST in xrLocateSpace: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStatePose: Session is lost
XR_ERROR_SESSION_LOST in xrLocateSpace: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStatePose: Session is lost
XR_ERROR_SESSION_LOST in xrLocateSpace: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateFloat: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateFloat: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateFloat: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateFloat: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateBoolean: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateBoolean: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateBoolean: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateBoolean: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateFloat: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateFloat: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateFloat: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateFloat: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateBoolean: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateBoolean: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateBoolean: Session is lost
XR_ERROR_SESSION_LOST in xrGetActionStateBoolean: Session is lost
XR_ERROR_SESSION_LOST in xrLocateHandJointsEXT: Session is lost
XR_ERROR_SESSION_LOST in xrLocateHandJointsEXT: Session is lost
```

And the only way to kill the process is by running `killall stardust-xr-server -9v`
