From: "Fede-26" <Fede-26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi crashes on specific web pages
Date: Sat, 09 Aug 2025 11:14:27 +0000
Message-ID: <307424.c3170630688@nixpkgs.nixlore.dev>
In-Reply-To: <307424@nixpkgs.nixlore.dev>
References: <307424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307424#issuecomment-3170630688
X-GitHub-Login: Fede-26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixOS it keeps crashing on some pages after loading (Youtube after starting a video, on amazon on specific products pages, ...).

I tried both nixpkgs `25.05` and `unstable` (both with `Vivaldi 7.5.3735.56 stable`) and the result is the same.

My derivation is:

```
(unstable.vivaldi.override {
  proprietaryCodecs = true;
  enableWidevine = true;
})
```

And the error are:

```
[11921:11947:0809/130922.992414:ERROR:chromium/google_apis/gcm/engine/registration_request.cc:291] Registration response error message: DEPRECATED_ENDPOINT
[11964:11964:0809/130928.665722:ERROR:chromium/ui/gl/gl_surface_presentation_helper.cc:260] GetVSyncParametersIfAvailable() failed for 1 times!
[11964:11964:0809/130941.663621:ERROR:chromium/ui/gl/gl_surface_presentation_helper.cc:260] GetVSyncParametersIfAvailable() failed for 2 times!
[11921:11921:0809/130944.946564:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130944.946575:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130945.289655:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130945.289768:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130945.543583:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130945.543597:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130945.545116:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11947:0809/130946.109156:ERROR:chromium/google_apis/gcm/engine/registration_request.cc:291] Registration response error message: DEPRECATED_ENDPOINT
[11921:11921:0809/130950.599732:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130950.599742:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130950.601308:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130950.862982:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130950.863000:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[11921:11921:0809/130950.869556:ERROR:chromium/extensions/browser/extension_host.cc:476] Received EventAck for extension jffbochibkahlbbmanpmndnhmeliecah for an unknown event.
[0809/130951.045745:ERROR:chromium/third_party/crashpad/crashpad/util/process/process_memory_range.cc:75] read out of range
```

But looking at the timings of the logs, I believe that the relevant error is the `read out of range` one.
