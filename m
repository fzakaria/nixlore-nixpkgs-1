From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stm32cubemx: Can't initiate JxBrowser engine
Date: Tue, 09 Jan 2024 22:47:44 +0000
Message-ID: <272342.c1883920215@nixpkgs.nixlore.dev>
In-Reply-To: <272342@nixpkgs.nixlore.dev>
References: <272342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272342#issuecomment-1883920215
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast replies! @asmir-abdulahovic  Do you recall how you approached debugging the issue?

EDIT: Turns out I get a similar but not identical error:
```
2024-01-09 23:02:39,925 [ERROR] JxBrowserEngine:70 - Can't initiate JxBrowser engine com.teamdev.jxbrowser.engine.ChromiumBinariesDeliveryException: com.teamdev.jxbrowser.engine.ChromiumBinariesDeliveryException: Failed to extract Chromium binaries into /home/veritas/.stm32cubemx/.jxbrowser-7.35.1/Chromium
Exception in thread "Thread-3" java.lang.NullPointerException: Cannot invoke "javax.swing.JComponent.setVisible(boolean)" because "this.webAppContainer" is null
	at com.st.microxplorer.plugins.userauth.UserAuth.activatePlugin(UserAuth.java:201)
	at com.st.microxplorer.maingui.MainFrame.lambda$initialization$0(MainFrame.java:190)
	at java.base/java.lang.Thread.run(Thread.java:1583)
```
This occurs at startup then clicking generate fails due to missing browser instance.

Running the jar directly with JxBrowser logs gives:

```
0:28:49.803 INFO Linux 6.6.0-asahi
0:28:49.804 INFO Java 17.0.7  64-bit (aarch64)
0:28:49.804 INFO JxBrowser version: 7.30.2
0:28:49.804 INFO Chromium version: 108.0.5359.215
0:28:49.804 INFO Temp folder: /tmp
0:28:49.845 DEBUG Creating target directory...
0:28:49.845 DEBUG Acquiring an exclusive lock...
0:28:49.845 DEBUG Verifying Chromium binaries...
0:28:49.845 DEBUG Using ChromiumVerifierLinux verifier...
0:28:49.845 DEBUG Verifying /home/veritas/.stm32cubemx/.jxbrowser-7.30.2/Chromium/locales/nl.pak...
0:28:49.845 DEBUG Verifying /home/veritas/.stm32cubemx/.jxbrowser-7.30.2/Chromium/locales/nl.pak... [FAIL] File does not exist
0:28:49.845 DEBUG Verifying Chromium binaries... [FAIL]
0:28:49.845 DEBUG Finding Chromium binaries in JARs...
0:28:49.845 DEBUG Finding chromium-linux64-arm.7z...
0:28:49.846 DEBUG Finding chromium-linux64-arm.7z... [FAIL]
0:28:49.846 DEBUG Releasing the exclusive lock...

```

which is not much.

nix-info:
```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.0-asahi, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
