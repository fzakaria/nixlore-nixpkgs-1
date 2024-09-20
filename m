From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Fri, 20 Sep 2024 11:13:25 +0000
Message-ID: <327982.c2363474083@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2363474083
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > But I keep getting a compile error:
> > > > ```
> > > > 00:22:03 21:46.07 error: failed to run custom build command for `webrender v0.62.0 (/build/source/engine/gfx/wr/webrender)`
> > > > 00:22:03 21:46.07 note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.
> > > > 00:22:03 21:46.07 Caused by:
> > > > 00:22:03 21:46.07   process didn't exit successfully: `/build/source/engine/obj-x86_64-pc-linux-gnu/instrumented/release/build/webrender-b970e3a2973cd0b8/build-script-build` (signal: 4, SIGILL: illegal instruction)
> > > > ```
> > > 
> > > 
> > > It seems https://github.com/zen-browser/desktop/blob/1.0.0-a.32/src/gfx/wr/webrender/src/picture-rs.patch causes build failure. I'v opened an issue in Zen Browser repo: [zen-browser/desktop#1070](https://github.com/zen-browser/desktop/issues/1070)
> > 
> > 
> > Update: Error disappears once I bumped to 1.0.0-a.34. But I get into a new trouble now.
> > With my new [drv](https://github.com/Zh40Le1ZOOB/nixpkgs/tree/e62241b3f74e68c4b2091fdae21d712b66174c76/pkgs/by-name/ze/zen-browser), build will stucks with following logs:
> > ```
> > 00:26:16 console.warn: services.settings: Ignoring preference override of remote settings server
> > 00:26:16 console.warn: services.settings: Allow by setting MOZ_REMOTE_SETTINGS_DEVTOOLS=1 in the environment
> > 00:26:17 Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.407796) [GFX1-]: glxtest: libEGL missing
> > 00:26:17 Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.407796) |[1][GFX1-]: glxtest: libGL.so.1 missing (t=0.407796) [GFX1-]: glxtest: libGL.so.1 missing
> > 00:26:17 Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.407796) |[1][GFX1-]: glxtest: libGL.so.1 missing (t=0.407796) |[2][GFX1-]: No GPUs detected via PCI
> > 00:26:17  (t=0.407796) [GFX1-]: No GPUs detected via PCI
> > 00:26:17 console.error: (new TypeError("NetworkError: Network request failed", "resource://services-settings/Utils.sys.mjs", 236))
> > 00:26:17 console.error: (new TypeError("NetworkError: Network request failed", "resource://services-settings/Utils.sys.mjs", 236))
> > 00:26:17 JavaScript error: resource://gre/modules/ShortcutUtils.sys.mjs, line 142: TypeError: keyAttribute is null
> > 00:26:17 console.info: "ZenThemeImporter: Initiating Zen theme importer"
> > 00:26:17 console.info: "ZenThemeImporter: Zen theme imported"
> > 00:26:17 console.info: "ZenWorkspaces: Initializing ZenWorkspaces..."
> > 00:26:17 JavaScript error: chrome://browser/content/tabbrowser/tabbrowser.js, line 6115: TypeError: this.selectedBrowser is undefined
> > 00:26:17 JavaScript error: , line 0: uncaught exception: undefined
> > 00:26:17 JavaScript error: , line 0: uncaught exception: undefined
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: resource:///modules/sessionstore/SessionStore.sys.mjs, line 2749: TypeError: browser is undefined
> > 00:26:17 console.info: "ZenThemeModifier: init browser layout"
> > 00:26:17 console.info: "Zen CKS: Initializing shortcuts"
> > 00:26:17 console.info: "Zen CKS: Shortcut changed"
> > 00:26:17 JavaScript error: chrome://browser/content/tabbrowser/tabbrowser.js, line 6122: TypeError: this.selectedTab is undefined
> > 00:26:17 Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.407796) |[1][GFX1-]: glxtest: libGL.so.1 missing (t=0.407796) |[2][GFX1-]: No GPUs detected via PCI
> > 00:26:17  (t=0.407796) |[3][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.94779) [GFX1-]: Failed GL context creation for WebRender: 0
> > 00:26:17 Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.407796) |[1][GFX1-]: glxtest: libGL.so.1 missing (t=0.407796) |[2][GFX1-]: No GPUs detected via PCI
> > 00:26:17  (t=0.407796) |[3][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.94779) |[4][GFX1-]: FEATURE_FAILURE_WEBRENDER_INITIALIZE_UNSPECIFIED (t=0.94779) [GFX1-]: FEATURE_FAILURE_WEBRENDER_INITIALIZE_UNSPECIFIED
> > 00:26:17 Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.407796) |[1][GFX1-]: glxtest: libGL.so.1 missing (t=0.407796) |[2][GFX1-]: No GPUs detected via PCI
> > 00:26:17  (t=0.407796) |[3][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.94779) |[4][GFX1-]: FEATURE_FAILURE_WEBRENDER_INITIALIZE_UNSPECIFIED (t=0.94779) |[5][GFX1-]: Failed to connect WebRenderBridgeChild. isParent=true (t=0.94779) [GFX1-]: Failed to connect WebRenderBridgeChild. isParent=true
> > 00:26:17 Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.407796) |[1][GFX1-]: glxtest: libGL.so.1 missing (t=0.407796) |[2][GFX1-]: No GPUs detected via PCI
> > 00:26:17  (t=0.407796) |[3][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.94779) |[4][GFX1-]: FEATURE_FAILURE_WEBRENDER_INITIALIZE_UNSPECIFIED (t=0.94779) |[5][GFX1-]: Failed to connect WebRenderBridgeChild. isParent=true (t=0.94779) |[6][GFX1-]: Fallback WR to SW-WR (t=0.94879) [GFX1-]: Fallback WR to SW-WR
> > 00:26:17 JavaScript error: resource:///modules/ReportBrokenSite.sys.mjs, line 389: TypeError: tabbrowser.selectedBrowser is undefined
> > 00:26:17 JavaScript error: chrome://browser/content/tabbrowser/tabbrowser.js, line 6115: TypeError: this.selectedBrowser is undefined
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: , line 0: TypeError: NetworkError when attempting to fetch resource.
> > 00:26:17 JavaScript error: resource:///modules/UrlbarInput.sys.mjs, line 1987: TypeError: WeakMap key undefined must be an object
> > 00:26:18 console.info: "ZenThemeModifier: set tabs max-height to" "378px"
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > It just keep stuck and doing nothing, I don't know how to deal with this yet.
> 
> Did you try to run `sh ./scripts/update-en-US-packs.sh`, and after that building?
> 
> The pipeline should look like this:
> 
> `pnpm run init (or pnpm bootstrap && pnpm import) && sh ./scripts/update-en-US-packs.sh && pnpm build`

It works, but there are still some problems. I don't know how to write `installPhase` for Zen Browser 🫤. I'm busy and not at home now but I'll try to copy Firefox's derivation for Zen Browser on my phone.
